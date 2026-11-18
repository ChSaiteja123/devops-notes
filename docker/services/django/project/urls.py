from django.urls import path

from project.views import health, home

urlpatterns = [
    path("", home),
    path("health", health),
]
