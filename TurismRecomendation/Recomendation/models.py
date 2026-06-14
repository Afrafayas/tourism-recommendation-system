from django.db import models
# Create your models here.
class login(models.Model):
    username = models.CharField(max_length=50)
    password = models.CharField(max_length=50)
    type = models.CharField(max_length=50)

class expert(models.Model):
    login_id = models.ForeignKey(login,on_delete=models.CASCADE)
    first_name = models.CharField(max_length=50)
    last_name = models.CharField(max_length=50)
    place_name = models.CharField(max_length=50)
    post = models.CharField(max_length=50)
    pin = models.IntegerField()
    phone = models.BigIntegerField()
    dob = models.CharField(max_length=50)
class category(models.Model):
    cat_name = models.CharField(max_length=50)
class place(models.Model):
      place_name = models.CharField(max_length=50)
      photo = models.FileField()
      video = models.FileField()
      description = models.CharField(max_length=50)
      cat_id = models.ForeignKey(category,on_delete=models.CASCADE)
      eid = models.ForeignKey(expert,on_delete=models.CASCADE)
      latitude = models.FloatField()
      longitude = models.FloatField()

class user(models.Model):
     login_id=models.ForeignKey(login,on_delete=models.CASCADE)
     first_name = models.CharField(max_length=50)
     last_name = models.CharField(max_length=50)
     place = models.CharField(max_length=50)
     post = models.CharField(max_length=50)
     pin = models.IntegerField()
     phone = models.BigIntegerField()
     dob = models.CharField(max_length=50)
class rating(models.Model):
      place_id=models.ForeignKey(place,on_delete=models.CASCADE)
      user_id=models.ForeignKey(user,on_delete=models.CASCADE)
      rating=models.CharField(max_length=50)
      date=models.DateField()
class travel_agency(models.Model):
      ta_name = models.CharField(max_length=50)
      ta_place = models.CharField(max_length=50)
      ta_post = models.CharField(max_length=50)
      ta_pin = models.IntegerField()
      ta_mail = models.CharField(max_length=50)
      login_id = models.ForeignKey(login, on_delete=models.CASCADE)
      expid = models.ForeignKey(expert, on_delete=models.CASCADE)
      latitude = models.FloatField()
      longitude = models.FloatField()
      ta_phone = models.BigIntegerField()
class budget(models.Model):
      ta_id = models.ForeignKey(travel_agency,on_delete=models.CASCADE)
      place_id = models.ForeignKey(place,on_delete=models.CASCADE)
      duration =  models.CharField(max_length=50)
      amount = models.CharField(max_length=50)
class trip(models.Model):
      budget_id = models.ForeignKey(budget,on_delete=models.CASCADE)
      user_id = models.ForeignKey(user,on_delete=models.CASCADE)
      date = models.DateField()
class booking(models.Model):
    user_id = models.ForeignKey(user, on_delete=models.CASCADE)
    place_id = models.ForeignKey(place, on_delete=models.CASCADE)
    no_of_seats = models.IntegerField()
    date=models.DateField()
    status=models.CharField(max_length=900)
class complaint(models.Model):
    date = models.CharField(max_length=50)
    complaint = models.CharField(max_length=50)
    reply = models.CharField(max_length=50)
    user_id = models.ForeignKey(user, on_delete=models.CASCADE)
    ta_id = models.ForeignKey(travel_agency, on_delete=models.CASCADE)
