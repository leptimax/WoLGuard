import os
from django.shortcuts import render, redirect
from django.contrib.auth import authenticate
from wakeonlan import send_magic_packet


def login_view(request):
    if request.method == "POST":
        username = request.POST.get("username")
        password = request.POST.get("password")
        if username == os.getenv("WOL_USERNAME") and password == os.getenv("WOL_PASSWORD"):
            send_magic_packet(os.getenv("WOL_MAC_ADDRESS"))
            return render(request, 'success.html')
        return render(request, 'login.html', {"error": "Identifians incorrects"})
    return render(request, 'login.html')

def success_view(request):
    return render(request, 'success.html')
