from django.http import HttpResponse


def home(request):
    return HttpResponse("Django local learning service\n", content_type="text/plain")


def health(request):
    return HttpResponse("ok\n", content_type="text/plain")
