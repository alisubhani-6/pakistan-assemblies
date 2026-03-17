from django.urls import path
from system import views

urlpatterns = [
    path('',views.home, name ='home'),
    path('punjab/',views.punjab, name='punjab'),
    path('Sindh/',views.Sindh, name='Sindh'),
    path('Balochistan/',views.Balochistan, name='Balochistan'),
    path('KPK/',views.KPK, name='KPK'),
    path('National/',views.National, name='National'),
    path('update-resolution/<int:resolution_id>/', views.update_resolution, name='update_resolution'),
    path('create-member/', views.create_member, name='create_member'),
    path('update-member/<int:member_id>/', views.update_member, name='update_member'),
    path('delete-member/', views.delete_member, name='delete_member'),
    path('change-speaker/', views.change_speaker, name='change_speaker'),
    path('update-cabinet/', views.update_cabinet, name='update_cabinet'),
    path('update_Nationalcabinet/', views.update_Nationalcabinet, name='update_Nationalcabinet'),
    path('create-resolution/', views.create_resolution, name='create_resolution'),
]