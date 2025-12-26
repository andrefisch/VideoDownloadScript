import pygame
import time

pygame.init()
pygame.mixer.music.load('note.mp3')
pygame.mixer.music.play()
time.sleep(5)
pygame.mixer.music.stop()
