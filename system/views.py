from django.shortcuts import render, get_object_or_404, redirect
from .models import Province,Location,Party,Person,Elected,NationalAssembly,ProvincialAssembly,NationalCabinet,ProvincialCabinet,Resolution
from django.contrib import messages
from django.http import HttpResponseRedirect
# Create your views here.

def create_member(request):
    if request.method == "POST":
        full_name = request.POST['full_name']
        cnic = request.POST['cnic']
        gender = request.POST['gender']
        dob = request.POST['date_of_birth']
        party_id = request.POST['party']
        location_id = request.POST['location']
        term_start = request.POST['term_start']
        term_end = request.POST['term_end']
        assembly_type = request.POST.get('assembly')
        party = Party.objects.get(id=party_id)
        location = Location.objects.get(id=location_id)

        person = Person.objects.create(
            full_name=full_name,
            cnic=cnic,
            gender=gender,
            date_of_birth=dob,
            party=party,
            location=location
        )
        elected_type = "MNA" if assembly_type == "National" else "MPA"

        elected = Elected.objects.create(
            person=person,
            elected_type=elected_type,
            term_start=term_start,
            term_end=term_end
        )

        if assembly_type == "National":
            NationalAssembly.objects.create(
                elected=elected
            )
        else:
            province_id = request.POST['province']
            province = Province.objects.get(id=province_id)

            ProvincialAssembly.objects.create(
                province=province,
                elected=elected
            )

        messages.success(request, "Member created successfully!")
        return HttpResponseRedirect(request.META.get('HTTP_REFERER', '/'))

    
def update_member(request, member_id):
    member = get_object_or_404(Person, id=member_id)
    if request.method == "POST":
        member.full_name = request.POST.get('name', member.full_name)
        member.cnic = request.POST.get('cnic', member.cnic)
        member.gender = request.POST.get('gender', member.gender)
        member.date_of_birth = request.POST.get('dob', member.date_of_birth)
        party_id = request.POST.get('party')
        location_id = request.POST.get('location')

        if party_id:
            member.party = Party.objects.get(id=party_id)
        if location_id:
            member.location = Location.objects.get(id=location_id)

        member.save()
        messages.success(request, "Member updated successfully!")
        return HttpResponseRedirect(request.META.get('HTTP_REFERER', '/'))


def delete_member(request):
    if request.method == "POST":
        member_id = request.POST.get('member_id')
        member = get_object_or_404(Person, id=member_id)
        member.delete()
        messages.success(request, "Member deleted successfully!")
        return HttpResponseRedirect(request.META.get('HTTP_REFERER', '/'))


def change_speaker(request):
    if request.method == "POST":
        new_speaker_id = request.POST.get('new_speaker_id')
        assembly_type = request.POST.get('assembly_type')
        try:
            new_speaker_person = Person.objects.get(id=new_speaker_id)
        except Person.DoesNotExist:
            messages.error(request, f"Person ID {new_speaker_id} does not exist.")
            return redirect(request.META.get('HTTP_REFERER', '/'))

        if assembly_type == "provincial":
            province_id = request.POST.get('province_id')
            province = get_object_or_404(Province, id=province_id)

            try:
                elected = Elected.objects.get(
                    person=new_speaker_person,
                    provincial_assembly__province=province
                )
            except Elected.DoesNotExist:
                messages.error(request, f"{new_speaker_person.full_name} is not a member of {province.province_name} Assembly.")
                return redirect(request.META.get('HTTP_REFERER', '/'))

            speaker_role = get_object_or_404(
                ProvincialCabinet,
                province=province,
                role='Speaker'
            )

        elif assembly_type == "national":
            try:
                elected = Elected.objects.get(
                    person=new_speaker_person,
                    national_assembly__isnull=False
                )
            except Elected.DoesNotExist:
                messages.error(request, f"{new_speaker_person.full_name} is not a member of the National Assembly.")
                return redirect(request.META.get('HTTP_REFERER', '/'))

            speaker_role = get_object_or_404(
                NationalCabinet,
                role='Speaker'
            )

        speaker_role.elected = elected
        speaker_role.save()

        messages.success(request, "Speaker updated successfully!")
        return redirect(request.META.get('HTTP_REFERER', '/'))



def update_cabinet(request):
    if request.method == "POST":
        province_id = request.POST.get('province_id')
        province = get_object_or_404(Province, id=province_id)

        role_field_map = {
            'cm_id': 'Chief Minister',
            'sp_id': 'Speaker',
            'dp_id': 'Deputy Speaker',
            'pm_id': 'Provincial Minister',
            'fm_id': 'Finance Minister',
            'em_id': 'Education Minister',
            'hm_id': 'Health Minister',
            'am_id': 'Agriculture Minister',
            'lm_id': 'Law Minister',
            'im_id': 'Information Minister',
        }

        errors = []

        for field_name, role_name in role_field_map.items():
            member_id = request.POST.get(field_name)
            if not member_id:
                continue

            try:
                person = Person.objects.get(id=member_id)
            except Person.DoesNotExist:
                errors.append(f"Person ID {member_id} for {role_name} does not exist.")
                continue

            try:
                elected = person.elections.get(provincial_assembly__province=province)
            except Elected.DoesNotExist:
                errors.append(f"{person.full_name} is not a member of {province.province_name} Assembly for {role_name}.")
                continue

            try:
                cabinet_entry = ProvincialCabinet.objects.get(province=province, role=role_name)
                cabinet_entry.elected = elected
                cabinet_entry.save()
            except ProvincialCabinet.DoesNotExist:
                errors.append(f"Cabinet role {role_name} not found in {province.province_name}.")
                continue

        if errors:
            for error in errors:
                messages.error(request, error)
        else:
            messages.success(request, "Cabinet updated successfully!")

        return redirect(request.META.get('HTTP_REFERER', '/'))



def update_Nationalcabinet(request):
    if request.method == "POST":

        role_field_map = {
            'cm_id': 'Prime Minister',
            'sp_id': 'Speaker',
            'dp_id': 'Deputy Speaker',
            'fm_id': 'Finance Minister',
            'em_id': 'Education Minister',
            'hm_id': 'Health Minister',
            'lm_id': 'Law Minister',
            'im_id': 'Information Minister',
            'Im_id': 'Interior Minister',
            'Fm_id': 'Foreign Minister',
            'dm_id': 'Defense Minister',
            'tm_id': 'Federal Minister',
        }

        errors = []

        for field_name, role_name in role_field_map.items():
            member_id = request.POST.get(field_name)
            if not member_id:
                continue

            try:
                person = Person.objects.get(id=member_id)
            except Person.DoesNotExist:
                errors.append(f"Person ID {member_id} for {role_name} does not exist.")
                continue

            try:
                elected = person.elections.get(national_assembly__isnull=False)
            except Elected.DoesNotExist:
                errors.append(f"{person.full_name} is not a member of the National Assembly for {role_name}.")
                continue

            try:
                cabinet_entry = NationalCabinet.objects.get(role=role_name)
                cabinet_entry.elected = elected
                cabinet_entry.save()
            except NationalCabinet.DoesNotExist:
                errors.append(f"Cabinet role {role_name} not found.")
                continue

        if errors:
            for error in errors:
                messages.error(request, error)
        else:
            messages.success(request, "Cabinet updated successfully!")

        return redirect(request.META.get('HTTP_REFERER', '/'))


def create_resolution(request):
    if request.method == "POST":

        title = request.POST.get('title')
        description = request.POST.get('description')

        if request.POST.get("from_national"):

            national_assembly = NationalAssembly.objects.first()

            Resolution.objects.create(
                title=title,
                description=description,
                national_assembly=national_assembly,
                status="Passed National"   
            )

            messages.success(
                request,
                "Resolution automatically passed by National Assembly."
            )

            return HttpResponseRedirect(
                request.META.get('HTTP_REFERER', '/')
            )

        provincial_assembly_id = request.POST.get('provincial_assembly')

        provincial_assembly = get_object_or_404(
            ProvincialAssembly,
            id=provincial_assembly_id
        )

        members = ProvincialAssembly.objects.filter(
            province=provincial_assembly.province
        )

        total_members = members.count()
        yes_votes = 0

        for member in members:
            vote = request.POST.get(f"vote_{member.id}")
            if vote == "yes":
                yes_votes += 1

        if yes_votes >= (total_members / 2):
            status = "Passed Provincial"
        else:
            status = "Rejected"

        Resolution.objects.create(
            title=title,
            description=description,
            provincial_assembly=provincial_assembly,
            status=status
        )

        messages.success(
            request,
            f"Resolution processed: Numbers = {yes_votes}/{total_members}"
        )

        return HttpResponseRedirect(
            request.META.get('HTTP_REFERER', '/')
        )
    


def update_resolution(request, resolution_id):
    if request.method == "POST":
        resolution = get_object_or_404(Resolution, id=resolution_id)
        new_status = request.POST.get('status')
        if new_status in ['Passed National', 'Rejected']:
            resolution.status = new_status
            resolution.save()
            messages.success(request, f"Resolution '{resolution.title}' updated to {new_status}")
    return redirect('National')


def punjab(request):
    punjab_province = get_object_or_404(Province, province_name="Punjab")
    
    members = ProvincialAssembly.objects.filter(province=punjab_province)

    speaker = ProvincialCabinet.objects.filter(province=punjab_province, role='Speaker').first()
    chairmen =  ProvincialCabinet.objects.filter(province=punjab_province, role='Chief Minister').first()
    dp =  ProvincialCabinet.objects.filter(province=punjab_province, role='Deputy Speaker').first()
    pm =  ProvincialCabinet.objects.filter(province=punjab_province, role='Provincial Minister').first()
    fm =  ProvincialCabinet.objects.filter(province=punjab_province, role='Finance Minister').first()
    em =  ProvincialCabinet.objects.filter(province=punjab_province, role='Education Minister').first()
    hm =  ProvincialCabinet.objects.filter(province=punjab_province, role='Health Minister').first()
    am =  ProvincialCabinet.objects.filter(province=punjab_province, role='Agriculture Minister').first()
    lm =  ProvincialCabinet.objects.filter(province=punjab_province, role='Law Minister').first()
    im =  ProvincialCabinet.objects.filter(province=punjab_province, role='Information Minister').first()
    parties = Party.objects.all()
    locations = Location.objects.filter(province=punjab_province)
    assembly = 'Punjab'
    img = 'https://newsimage.radio.gov.pk/20240223/15218083171708665908.png'
    
    context = {
        'assembly':assembly,
        'punjab_province': punjab_province,
        'members': members,
        'sp':speaker,
        'cm': chairmen,
        'dp':dp,
        'pm':pm,
        'fm':fm,
        'hm':hm,
        'em':em,
        'am':am,
        'lm':lm,
        'im':im,
        'parties': parties,
        'locations': locations,
        'img' : img
    }
    
    return render(request, 'system/assembly.html', context)


def Sindh(request):
    punjab_province = get_object_or_404(Province, province_name="Sindh")
    
    members = ProvincialAssembly.objects.filter(province=punjab_province)

    speaker = ProvincialCabinet.objects.filter(province=punjab_province, role='Speaker').first()
    chairmen =  ProvincialCabinet.objects.filter(province=punjab_province, role='Chief Minister').first()
    dp =  ProvincialCabinet.objects.filter(province=punjab_province, role='Deputy Speaker').first()
    pm =  ProvincialCabinet.objects.filter(province=punjab_province, role='Provincial Minister').first()
    fm =  ProvincialCabinet.objects.filter(province=punjab_province, role='Finance Minister').first()
    em =  ProvincialCabinet.objects.filter(province=punjab_province, role='Education Minister').first()
    hm =  ProvincialCabinet.objects.filter(province=punjab_province, role='Health Minister').first()
    am =  ProvincialCabinet.objects.filter(province=punjab_province, role='Agriculture Minister').first()
    lm =  ProvincialCabinet.objects.filter(province=punjab_province, role='Law Minister').first()
    im =  ProvincialCabinet.objects.filter(province=punjab_province, role='Information Minister').first()
    parties = Party.objects.all()
    locations = Location.objects.filter(province=punjab_province)
    assembly = 'Sindh'
    img = 'https://newsimage.radio.gov.pk/20240917/3839142531726544456.jpg'
    
    context = {
        'assembly':assembly,
        'punjab_province': punjab_province,
        'members': members,
        'sp':speaker,
        'cm': chairmen,
        'dp':dp,
        'pm':pm,
        'fm':fm,
        'hm':hm,
        'em':em,
        'am':am,
        'lm':lm,
        'im':im,
        'parties': parties,
        'locations': locations,
        'img' : img
    }
    
    return render(request, 'system/assembly.html', context)


def Balochistan(request):
    punjab_province = get_object_or_404(Province, province_name="Balochistan")
    
    members = ProvincialAssembly.objects.filter(province=punjab_province)

    speaker = ProvincialCabinet.objects.filter(province=punjab_province, role='Speaker').first()
    chairmen =  ProvincialCabinet.objects.filter(province=punjab_province, role='Chief Minister').first()
    dp =  ProvincialCabinet.objects.filter(province=punjab_province, role='Deputy Speaker').first()
    pm =  ProvincialCabinet.objects.filter(province=punjab_province, role='Provincial Minister').first()
    fm =  ProvincialCabinet.objects.filter(province=punjab_province, role='Finance Minister').first()
    em =  ProvincialCabinet.objects.filter(province=punjab_province, role='Education Minister').first()
    hm =  ProvincialCabinet.objects.filter(province=punjab_province, role='Health Minister').first()
    am =  ProvincialCabinet.objects.filter(province=punjab_province, role='Agriculture Minister').first()
    lm =  ProvincialCabinet.objects.filter(province=punjab_province, role='Law Minister').first()
    im =  ProvincialCabinet.objects.filter(province=punjab_province, role='Information Minister').first()
    parties = Party.objects.all()
    locations = Location.objects.filter(province=punjab_province)
    assembly = 'Balochistan'
    img = 'https://pakgeography.com/wp-content/uploads/2024/08/Balochistan-Assembly-1.jpg'
    
    context = {
        'assembly':assembly,
        'punjab_province': punjab_province,
        'members': members,
        'sp':speaker,
        'cm': chairmen,
        'dp':dp,
        'pm':pm,
        'fm':fm,
        'hm':hm,
        'em':em,
        'am':am,
        'lm':lm,
        'im':im,
        'parties': parties,
        'locations': locations,
        'img' : img
    }
    
    return render(request, 'system/assembly.html', context)

def KPK(request):
    punjab_province = get_object_or_404(Province, province_name="KPK")
    
    members = ProvincialAssembly.objects.filter(province=punjab_province)

    speaker = ProvincialCabinet.objects.filter(province=punjab_province, role='Speaker').first()
    chairmen =  ProvincialCabinet.objects.filter(province=punjab_province, role='Chief Minister').first()
    dp =  ProvincialCabinet.objects.filter(province=punjab_province, role='Deputy Speaker').first()
    pm =  ProvincialCabinet.objects.filter(province=punjab_province, role='Provincial Minister').first()
    fm =  ProvincialCabinet.objects.filter(province=punjab_province, role='Finance Minister').first()
    em =  ProvincialCabinet.objects.filter(province=punjab_province, role='Education Minister').first()
    hm =  ProvincialCabinet.objects.filter(province=punjab_province, role='Health Minister').first()
    am =  ProvincialCabinet.objects.filter(province=punjab_province, role='Agriculture Minister').first()
    lm =  ProvincialCabinet.objects.filter(province=punjab_province, role='Law Minister').first()
    im =  ProvincialCabinet.objects.filter(province=punjab_province, role='Information Minister').first()
    parties = Party.objects.all()
    locations = Location.objects.filter(province=punjab_province)
    assembly = 'KPK'
    img = 'https://img.dunyanews.tv/news/2025/July/07-03-25/news_big_images/892589_70574261.jpg'
    
    context = {
        'assembly':assembly,
        'punjab_province': punjab_province,
        'members': members,
        'sp':speaker,
        'cm': chairmen,
        'dp':dp,
        'pm':pm,
        'fm':fm,
        'hm':hm,
        'em':em,
        'am':am,
        'lm':lm,
        'im':im,
        'parties': parties,
        'locations': locations,
        'img' : img
    }
    
    return render(request, 'system/assembly.html', context)


def National(request):
    
    members = NationalAssembly.objects.all()

    pending_resolutions = Resolution.objects.filter(
        status__in=['Proposed', 'Passed Provincial']
    )
    passed_resolutions = Resolution.objects.filter(
        status__in=['Passed National']
    )

    speaker = NationalCabinet.objects.filter(role='Speaker').first()
    president =  NationalCabinet.objects.filter(role='President').first()
    chairmen =  NationalCabinet.objects.filter(role='Prime Minister').first()
    dp =  NationalCabinet.objects.filter(role='Deputy Speaker').first()
    fm =  NationalCabinet.objects.filter(role='Finance Minister').first()
    em =  NationalCabinet.objects.filter(role='Education Minister').first()
    hm =  NationalCabinet.objects.filter(role='Health Minister').first()
    lm =  NationalCabinet.objects.filter(role='Law Minister').first()
    im =  NationalCabinet.objects.filter(role='Information Minister').first()
    Im =  NationalCabinet.objects.filter(role='Interior Minister').first()
    Fm =  NationalCabinet.objects.filter(role='Foreign Minister').first()
    dm =  NationalCabinet.objects.filter(role='Defense Minister').first()
    tm =  NationalCabinet.objects.filter(role='Federal Minister').first()
    parties = Party.objects.all()
    locations = Location.objects.all()
    assembly = 'National'
    img = 'https://www.senate.gov.pk/en/images/parliament.jpg'
    
    context = {
        'assembly':assembly,
        'members': members,
        'pending_resolutions': pending_resolutions,
        'passed_resolutions': passed_resolutions,
        'sp':speaker,
        'cm': chairmen,
        'dp':dp,
        'fm':fm,
        'hm':hm,
        'em':em,
        'lm':lm,
        'im':im,
        'pt': president,
        'Im':Im,
        'Fm':Fm,
        'dm':dm,
        'tm':tm,
        'parties': parties,
        'locations': locations,
        'img' :img
    }
    
    return render(request, 'system/national.html', context)


def home(request):
    return render(request, 'system/home.html')