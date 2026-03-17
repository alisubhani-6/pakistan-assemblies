from django.contrib import admin
from .models import Province,Location,Party,Person,Elected,NationalAssembly,ProvincialAssembly,NationalCabinet,ProvincialCabinet,Resolution
# Register your models here.
admin.site.register(Province)
admin.site.register(Location)
admin.site.register(Party)
admin.site.register(Person)
admin.site.register(Elected)
admin.site.register(NationalAssembly)
admin.site.register(ProvincialAssembly)
admin.site.register(NationalCabinet)
admin.site.register(ProvincialCabinet)
admin.site.register(Resolution)