import hashlib
import random


def huella_de_ficha_ficticia():
    return hashlib.sha512(b"ficha-ficticia-utp").hexdigest()


def codigo_de_demostracion():
    return random.randint(100000, 999999)
