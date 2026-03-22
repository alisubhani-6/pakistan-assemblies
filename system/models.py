from django.db import models
from django.core.exceptions import ValidationError
# Create your models here.
class Province(models.Model):
    province_name = models.CharField(max_length=15, unique=True)

    def __str__(self):
        return self.province_name
    
class Location(models.Model):
    province = models.ForeignKey(
        Province,
        on_delete=models.RESTRICT,
        related_name="locations"
    )
    city = models.CharField(max_length=100)
    constituency_number = models.IntegerField()

    class Meta:
        unique_together = ('province', 'constituency_number')

    def __str__(self):
        return f"{self.city} - NA/PA {self.constituency_number}"
    
class Party(models.Model):
    party_name = models.CharField(max_length=100, unique=True)
    party_leader = models.CharField(max_length=100)
    founded_date = models.DateField()

    def __str__(self):
        return self.party_name

class Person(models.Model):
    GENDER_CHOICES = [
        ('Male', 'Male'),
        ('Female', 'Female'),
    ]

    full_name = models.CharField(max_length=100)
    cnic = models.CharField(max_length=15, unique=True)
    gender = models.CharField(max_length=6, choices=GENDER_CHOICES)
    date_of_birth = models.DateField()

    party = models.ForeignKey(
        Party,
        on_delete=models.RESTRICT,
        related_name="members"
    )
    location = models.ForeignKey(
        Location,
        on_delete=models.RESTRICT,
        related_name="residents"
    )

    def __str__(self):
        return self.full_name


class Elected(models.Model):
    ELECTED_TYPE_CHOICES = [
        ('MNA', 'MNA'),
        ('MPA', 'MPA'),
    ]

    person = models.ForeignKey(
        Person,
        on_delete=models.CASCADE,
        related_name="elections"
    )
    elected_type = models.CharField(max_length=3, choices=ELECTED_TYPE_CHOICES)
    term_start = models.DateField()
    term_end = models.DateField()

    def clean(self):
        if self.term_end <= self.term_start:
            raise ValidationError("Term end must be after term start")

    def __str__(self):
        return f"{self.person.full_name} ({self.elected_type})"


class NationalAssembly(models.Model):
    elected = models.OneToOneField(
        Elected,
        on_delete=models.CASCADE,
        related_name="national_assembly"
    )

    def __str__(self):
        return f"National Assembly - {self.elected.person.full_name}"


class ProvincialAssembly(models.Model):
    province = models.ForeignKey(
        Province,
        on_delete=models.RESTRICT,
        related_name="provincial_assemblies"
    )
    elected = models.OneToOneField(
        Elected,
        on_delete=models.CASCADE,
        related_name="provincial_assembly"
    )

    def __str__(self):
        return f"{self.province} - {self.elected.person.full_name}"


class NationalCabinet(models.Model):
    ROLE_CHOICES = [
        ('President', 'President'),
        ('Prime Minister', 'Prime Minister'),
        ('Speaker', 'Speaker'),
        ('Deputy Speaker', 'Deputy Speaker'),
        ('Finance Minister', 'Finance Minister'),
        ('Interior Minister', 'Interior Minister'),
        ('Foreign Minister', 'Foreign Minister'),
        ('Defense Minister', 'Defense Minister'),
        ('Education Minister', 'Education Minister'),
        ('Health Minister', 'Health Minister'),
        ('Law Minister', 'Law Minister'),
        ('Information Minister', 'Information Minister'),
        ('Federal Minister', 'Federal Minister'),
    ]

    elected = models.ForeignKey(
        Elected,
        on_delete=models.CASCADE,
        related_name="national_roles"
    )
    role = models.CharField(max_length=50, choices=ROLE_CHOICES)

    class Meta:
        unique_together = ('role', 'elected')

    def __str__(self):
        return f"{self.role} - {self.elected.person.full_name}"


class ProvincialCabinet(models.Model):
    ROLE_CHOICES = [
        ('Chief Minister', 'Chief Minister'),
        ('Speaker', 'Speaker'),
        ('Deputy Speaker', 'Deputy Speaker'),
        ('Provincial Minister', 'Provincial Minister'),
        ('Finance Minister', 'Finance Minister'),
        ('Education Minister', 'Education Minister'),
        ('Health Minister', 'Health Minister'),
        ('Agriculture Minister', 'Agriculture Minister'),
        ('Law Minister', 'Law Minister'),
        ('Information Minister', 'Information Minister'),
    ]

    elected = models.ForeignKey(
        Elected,
        on_delete=models.CASCADE,
        related_name="provincial_roles"
    )
    province = models.ForeignKey(
        Province,
        on_delete=models.RESTRICT,
        related_name="cabinet"
    )
    role = models.CharField(max_length=50, choices=ROLE_CHOICES)

    class Meta:
        unique_together = ('province', 'role')

    def __str__(self):
        return f"{self.role} - {self.province}"


class Resolution(models.Model):
    STATUS_CHOICES = [
        ('Proposed', 'Proposed'),
        ('Passed Provincial', 'Passed Provincial'),
        ('Passed National', 'Passed National'),
        ('Rejected', 'Rejected'),
    ]

    title = models.CharField(max_length=200)
    description = models.TextField()

    provincial_assembly = models.ForeignKey(
    ProvincialAssembly,
    on_delete=models.CASCADE,
    null=True,
    blank=True,
    related_name="resolutions"
)
    national_assembly = models.ForeignKey(
        NationalAssembly,
        on_delete=models.SET_NULL,
        null=True,
        blank=True,
        related_name="resolutions"
    )

    status = models.CharField(
        max_length=20,
        choices=STATUS_CHOICES,
        default='Proposed'
    )

    def __str__(self):
        return self.title
