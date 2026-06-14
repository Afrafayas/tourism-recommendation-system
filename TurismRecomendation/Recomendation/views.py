import json
from datetime import datetime
from django.contrib import auth
from django.contrib.auth.decorators import login_required
from django.core.files.storage import FileSystemStorage
from django.shortcuts import render, HttpResponse, redirect
# Create your views here.
from Recomendation.models import *
from Recomendation.models import travel_agency
from Recomendation.rec import recommendor
def logout(request):
    auth.logout(request)
    return render(request,"index.html")
def main(request):
    return render(request,"index.html")
def login_code(request):
    username = request.POST['textfield']
    password = request.POST['textfield2']
    ob = login.objects.get(username=username, password=password)
    if ob is None:
        return HttpResponse('''<scripts>alert("Invalid");window.location="/"</script>''')
    elif ob.type == "admin":
        ob1=auth.authenticate(username='admin',password='admin')
        if ob1 is not None:
            auth.login(request,ob1)
        return HttpResponse('''<script>alert("welcome admin");window.location="/adminhome"</script>''')
    elif ob.type == "expert":
        request.session['lid'] = ob.id
        ob1 = auth.authenticate(username='admin', password='admin')
        if ob1 is not None:
            auth.login(request, ob1)
        return HttpResponse('''<script>alert("welcome expert");window.location="/experthome"</script>''')
    elif ob.type == "travel_agency":
        request.session['lid'] = ob.id
        ob1 = auth.authenticate(username='admin', password='admin')
        if ob1 is not None:
            auth.login(request, ob1)
        return HttpResponse('''<script>alert("welcome travel agency");window.location="/tahome"</script>''')
    else:
        return HttpResponse('''<scripts>alert("Invalid");window.location="/"</scripts>''')
@login_required(login_url='/')
def adminhome(request):
    return render(request, "Admin/Admin_Home.html")
@login_required(login_url='/')
def approvetravelagency(request):
    ob = travel_agency.objects.all()
    return render(request,"Admin/Approve_Travel Agency.html", {'val': ob})
@login_required(login_url='/')
def editcategory(request,id):
    ob = category.objects.get(id=id)
    request.session['catid'] = id
    return render(request, 'Admin/editcategory.html', {'val': ob})
@login_required(login_url='/')
def updatecategory(request):
    categorys = request.POST['textfield']
    cob = category.objects.get(id=request.session['catid'])
    cob.cat_name = categorys
    cob.save()
    return HttpResponse('''<script>alert("updated");window.location='/categorymanagement'</script>''')
@login_required(login_url='/')
def categoryadd(request):
    return render(request, "Admin/Category_Add.html")
@login_required(login_url='/')
def addcat(request):
    categorys = request.POST['textfield']
    cob = category()
    cob.cat_name = categorys
    cob.save()
    return HttpResponse('''<script>alert(" added");window.location='/categorymanagement'</script>''')
@login_required(login_url='/')
def categorymanagement(request):
    ob = category.objects.all()
    return render(request, "Admin/Category_Management.html", {'val': ob})
@login_required(login_url='/')
def editexpert(request,id):
    ob=expert.objects.get(id=id)
    request.session['exid']=id
    return render(request,'Admin/editexpert.html',{'val':ob})
@login_required(login_url='/')
def updateexpert(request):
    firstname = request.POST['textfield3']
    lastname = request.POST['textfield4']
    place = request.POST['textfield5']
    post = request.POST['textfield6']
    pin = request.POST['textfield7']
    phone = request.POST['textfield9']
    dob = request.POST['textfield10']
    iob = expert.objects.get(id=request.session['exid'])
    iob.first_name = firstname
    iob.last_name = lastname
    iob.place = place
    iob.post = post
    iob.pin = pin

    iob.phone = phone
    iob.dob = dob
    iob.save()
    return HttpResponse('''<script>alert("updated");window.location = '/expertmanagement'</script>''')
@login_required(login_url='/')
def deleteexpert(request,id):
    ob=expert.objects.get(login_id__id=id)
    ob.delete()
    obb=login.objects.get(id=id)
    obb.delete()
    return HttpResponse('''<script>alert("deleted");window.location = '/expertmanagement'</script>''')
@login_required(login_url='/')
def deletecategory(request,id):
    ob=category.objects.get(id=id)
    ob.delete()
    return HttpResponse('''<script>alert("deleted");window.location = '/categorymanagement'</script>''')
@login_required(login_url='/')

def deleteplace(request,id):
    ob = place.objects.get(id=id)
    ob.delete()
    return HttpResponse('''<script>alert("deleted");window.location = '/manageplacedetails'</script>''')
@login_required(login_url='/')

def deleteTA(request,id):
    ob = travel_agency.objects.get(id=id)
    ob.delete()
    return  HttpResponse('''<script>alert("deleted");window.location = '/managetainfo'</script>''')
@login_required(login_url='/')

def deletebudget(request,id):
    ob = budget.objects.get(id = id)
    ob.delete()
    return HttpResponse('''<script>alert("deleted");window.location = '/managebudgetinfo'</script>''')
@login_required(login_url='/')

def expertadd(request):
    return render(request,"Admin/Expert_Add.html")
@login_required(login_url='/')

def expertreg(request):
    username = request.POST['textfield']
    pw = request.POST['textfield2']
    firstname = request.POST['textfield3']
    lastname = request.POST['textfield4']
    place = request.POST['textfield5']
    post = request.POST['textfield6']
    pin = request.POST['textfield7']
    phone = request.POST['textfield9']
    dob = request.POST['textfield10']
    ob = login()
    ob.username = username
    ob.password = pw
    ob.type ='expert'
    ob.save()
    iob = expert()
    iob.first_name = firstname
    iob.last_name = lastname
    iob.place_name = place
    iob.post = post
    iob.pin = pin

    iob.phone = phone
    iob.dob = dob
    iob.login_id = ob
    iob.save()
    return HttpResponse('''<script>alert("added");window.location = '/expertmanagement'</script>''')
@login_required(login_url='/')

def expertmanagement(request):
    ob =expert.objects.all()
    print(ob)

    return render(request,"Admin/Expert_Management.html" ,{'val': ob})
@login_required(login_url='/')

def viewrating(request):
    ob = rating.objects.all()
    return render(request,"Admin/View_Rating.html",{'val': ob})

@login_required(login_url='/')

def reprt(request):
    ob = booking.objects.all()
    return render(request,"Admin/report.html",{'val': ob})

@login_required(login_url='/')
def reprt1(request):
    sdate=request.POST['d1']
    edate=request.POST['d2']
    ob = booking.objects.filter(date__gte=sdate,date__lte=edate)
    return render(request,"Admin/report.html",{'val': ob,'sd':sdate,'ed':edate})


@login_required(login_url='/')

def addplacedetails(request):
    ob = category.objects.all()
    return render(request, "Expert/Add_PlaceDetails.html", {'val': ob})

@login_required(login_url='/')

def placeadd(request):
    placename = request.POST['textfield']
    cat = request.POST['select']
    phot = request.FILES['file']
    fs = FileSystemStorage()
    fs = fs.save(phot.name, phot)
    vid = request.FILES['file2']
    ps = FileSystemStorage()
    pp = ps.save(vid.name, vid)
    descr = request.POST['textfield2']
    lat = request.POST['textfield3']
    longi = request.POST['textfield4']

    pob = place()
    pob.eid=expert.objects.get(login_id__id=request.session['lid'])
    pob.place_name = placename
    pob.photo = fs
    pob.video = pp
    pob.cat_id = category.objects.get(id=cat)
    pob.description = descr
    pob.latitude = lat
    pob.longitude = longi
    pob.save()
    return HttpResponse('''<script>alert("added");window.location='/manageplacedetails'</script>''')

@login_required(login_url='/')
def addtainformation(request):
    return render(request, "Expert/Add_TA information.html")

@login_required(login_url='/')
def editplace(request,id):
    oob=category.objects.all()
    ob = place.objects.get(id=id)
    request.session['placeid'] = id
    return render(request, 'Expert/editplace.html', {'val': ob,'val1':oob})
@login_required(login_url='/')
def updateplace(request):
    placename = request.POST['textfield']
    cat = request.POST['select']
    phot = request.FILES['file']
    fs = FileSystemStorage()
    fs = fs.save(phot.name, phot)
    vid = request.FILES['file2']
    ps = FileSystemStorage()
    pp = ps.save(vid.name, vid)
    descr = request.POST['textfield2']
    lat = request.POST['textfield3']
    longi = request.POST['textfield4']
    pob = place.objects.get(id=request.session['placeid'])
    pob.place_name = placename
    pob.photo = phot
    pob.video = vid
    pob.eid = expert.objects.get(login_id__id=request.session['lid'])
    pob.cat_id = category.objects.get(id=cat)
    pob.description = descr
    pob.latitude = lat
    pob.longitude = longi
    pob.save()
    return HttpResponse('''<script>alert("updated");window.location='/manageplacedetails'</script>''')


@login_required(login_url='/')
def editTA(request,id):
    ob = travel_agency.objects.get(id=id)
    request.session['taid'] = id
    return render(request, 'Expert/editTA.html', {'val': ob})
@login_required(login_url='/')
def updateTA(request):
    taname = request.POST['textfield']
    taplace = request.POST['textfield2']
    tapost = request.POST['textfield3']
    tapin = request.POST['textfield4']
    tamail = request.POST['textfield7']
    lat = request.POST['textfield8']
    longi = request.POST['textfield9']
    taphone = request.POST['textfield10']
    taob = travel_agency.objects.get(id=request.session['taid'])
    taob.ta_name = taname
    taob.ta_place = taplace
    taob.ta_post = tapost
    taob.ta_pin = tapin
    taob.ta_mail = tamail
    taob.latitude = lat
    taob.longitude = longi
    taob.ta_phone = taphone
    taob.save()
    return HttpResponse('''<script>alert("updated");window.location='/managetainfo'</script>''')

@login_required(login_url='/')
def managetainfo(request):
    ob = travel_agency.objects.all()
    print(ob)
    return render(request, "Expert/Manage_TA_information.html", {'val': ob})

@login_required(login_url='/')
def taAdd(request):
    taname = request.POST['textfield']
    taplace = request.POST['textfield2']
    tapost = request.POST['textfield3']
    tapin = request.POST['textfield4']
    tamail = request.POST['textfield7']
    tausername = request.POST['textfield5']
    tapassword = request.POST['textfield6']
    lat = request.POST['textfield8']
    longi = request.POST['textfield9']
    taphone = request.POST['textfield10']
    ob = login()
    ob.username = tausername
    ob.password = tapassword
    ob.type = 'pending'
    ob.save()
    taob = travel_agency()
    taob.ta_name = taname
    taob.ta_place = taplace
    taob.ta_post = tapost
    taob.ta_pin = tapin
    taob.ta_mail = tamail
    taob.ta_username = tausername
    taob.ta_password = tapassword
    taob.latitude = lat
    taob.longitude = longi
    taob.ta_phone = taphone
    taob.login_id = ob
    taob.expid=expert.objects.get(login_id__id=request.session['lid'])
    taob.save()
    return HttpResponse('''<script>alert("added");window.location='/managetainfo'</script>''')

@login_required(login_url='/')
def blockunblockta(request):
    ob = travel_agency.objects.filter(expid__login_id__id=request.session['lid'])
    return render(request, "Expert/Block_unblockTA.html", {'val': ob})

@login_required(login_url='/')
def experthome(request):
    return render(request, "Expert/Expert_Home.html")

@login_required(login_url='/')
def manageplacedetails(request):
    ob = category.objects.all()
    return render(request, "Expert/Manage_placeDetails.html", {'val': ob})

@login_required(login_url='/')
def searchplace(request):
    cate=request.POST['select']
    ob = category.objects.all()
    obb=place.objects.filter(eid__login_id__id=request.session['lid'],cat_id__id=cate)
    print(obb,"tttttttt")
    return render(request, "Expert/Manage_placeDetails.html", {'val': ob,'val1':obb})

@login_required(login_url='/')
def sendreply(request,id):
    request.session['compid']=id
    return render(request, "Expert/Send_Reply.html")

@login_required(login_url='/')
def send_reply(request):
    reply=request.POST['textfield']
    ob=complaint.objects.get(id=request.session['compid'])
    ob.reply=reply
    ob.save()
    return HttpResponse('''<script>alert("replied");window.location='/viewcomplaintandsendreply'</script>''')

@login_required(login_url='/')
def viewcategory(request):
    ob=category.objects.all()
    return render(request, "Expert/View_Category.html",{'val':ob})

@login_required(login_url='/')
def viewcomplaintandsendreply(request):
    ob=complaint.objects.filter(ta_id__expid__login_id__id=request.session['lid'])
    print(ob,"oooooooooooooooooooooo")
    return render(request, "Expert/View_Complaint and Send Reply.html",{'val':ob})

@login_required(login_url='/')
def viewtravelagencyinfo(request):
    return render(request, "Expert/View_Travel Agency Info.html")

@login_required(login_url='/')
def editbudget(request,id):
    oob = place.objects.all()
    ob = budget.objects.get(id=id)
    request.session['budid'] = id
    return render(request, 'TA/editbudget.html', {'val': ob,'val1': oob})

@login_required(login_url='/')
def updatebudget(request):
    placename = request.POST['select']
    duration = request.POST['textfield']
    amount = request.POST['textfield2']
    budob = budget.objects.get(id=request.session['budid'])
    budob.ta_id = travel_agency.objects.get(login_id__id=request.session['lid'])
    budob.place_id = place.objects.get(id=placename)
    budob.duration = duration
    budob.amount = amount
    budob.save()
    return HttpResponse('''<script>alert("updated");window.location='/managebudgetinfo'</script>''')

@login_required(login_url='/')
def addbudget(request):
    ob = place.objects.all()
    return render(request, "TA/Add_Budget.html", {'val': ob})

@login_required(login_url='/')

def managebudgetinfo(request):
    ob = budget.objects.filter(ta_id__login_id__id=request.session['lid'])
    print(ob,"============================")
    return render(request, "TA/Manage_Budget_Info.html", {'val': ob})




@login_required(login_url='/')

def tahome(request):
    return render(request, "TA/TA Home.html")

@login_required(login_url='/')

def viewbookinginfoandupdatestatus(request):
    ob1=travel_agency.objects.get(login_id__id=request.session['lid'])
    ob = booking.objects.filter(place_id__eid__id=ob1.expid.id)
    return render(request, "TA/View_booking_info_and_update_status.html", {'val': ob})

@login_required(login_url='/')

def budadd(request):

    placename = request.POST['select']
    duration = request.POST['textfield']
    amount = request.POST['textfield2']
    budob = budget()
    budob.ta_id = travel_agency.objects.get(login_id__id=request.session['lid'])

    budob.place_id = place.objects.get(id=placename)
    budob.duration = duration
    budob.amount = amount

    budob.save()
    return HttpResponse('''<script>alert("added");window.location='/managebudgetinfo'</script>''')
@login_required(login_url='/')

def viewplaces(request):
    ob = place.objects.all()

    return render(request,"Admin/View_Places.html", {'val': ob})
@login_required(login_url='/')

def approveTA2(request,id):
    ob=booking.objects.get(id=id)
    ob.status='accepted'
    ob.save()
    return HttpResponse('''<script>alert("Accepted");window.location='/viewbookinginfoandupdatestatus'</script>''')
@login_required(login_url='/')
def rejectTA2(request,id):
    ob = booking.objects.get(id=id)
    ob.status = 'rejected'
    ob.save()
    return HttpResponse('''<script>alert("rejected");window.location='/viewbookinginfoandupdatestatus'</script>''')
@login_required(login_url='/')

def approveTA(request,id):
    ob=login.objects.get(id=id)
    ob.type='travel_agency'
    ob.save()
    return HttpResponse('''<script>alert("Accepted");window.location='/approvetravelagency'</script>''')

@login_required(login_url='/')
def rejectTA(request,id):
    ob = login.objects.get(id=id)
    ob.type = 'reject'
    ob.save()
    return HttpResponse('''<script>alert("rejected");window.location='/approvetravelagency'</script>''')
@login_required(login_url='/')
def blockTA(request,id):
    ob = login.objects.get(id=id)
    ob.type='block'
    ob.save()
    return HttpResponse('''<script>alert("blocked");window.location='/blockunblockta'</script>''')

@login_required(login_url='/')
def unblockTA(request,id):
    ob = login.objects.get(id=id)
    ob.type='travel_agency'
    ob.save()
    return HttpResponse('''<script>alert("unblocked");window.location='/blockunblockta'</script>''')
################################################webservice###################################
def userlogincode(request):
    username=request.POST['uname']
    password=request.POST['pw']
    ob=login.objects.get(username=username,password=password)
    if ob is None:
        data={"task":"invalid"}
    else:
        data={"task":"success",'lid':str(ob.id)}
    r=json.dumps(data)
    print(r)
    return HttpResponse(r)

def userrating(request):
    pid=request.POST['place']
    rating2 = request.POST['rating']
    lid=request.POST['lid']
    ob = rating()
    ob.place_id=place.objects.get(id=pid)
    ob.user_id=user.objects.get(login_id__id=lid)
    ob.rating = rating2
    ob.date=datetime.today()
    ob.save()
    data = {"task": "valid"}
    r = json.dumps(data)
    return HttpResponse(r)

def vbudget(request):
    pid = request.POST['pid']
    try:
        from django.db import connection
        cursor = connection.cursor()
        cursor.execute(
            "SELECT ROUND(AVG(`recomendation_rating`.`rating`),1) AS rating FROM `recomendation_place` LEFT JOIN `recomendation_rating` ON `recomendation_place`.`id`=`recomendation_rating`.`place_id_id` WHERE `recomendation_place`.id='" + str(
                pid) + "'")
        ob1 = cursor.fetchone()
        print(ob1,"=====================")
        if len(ob1)==0:
            rtg = 0
        else:
            rtg = str(ob1[0])
        data = []
        from django.db.models import Max
        ob2 = place.objects.get(id=pid)
        ob3 = travel_agency.objects.filter(expid=ob2.eid).aggregate(Max('id'))
        res = travel_agency.objects.get(id=ob3['id__max'])
        print(res, "========================")
        ob = budget.objects.get(place_id__id=pid)
        data = {"bgt":ob.amount,'dur':ob.duration,'res':"ok",'rtg':rtg,'ag':res.ta_name}
        r = json.dumps(data)
        return HttpResponse(r)
    except:
        from django.db import connection
        cursor = connection.cursor()
        cursor.execute(
            "SELECT ROUND(AVG(`recomendation_rating`.`rating`),1) AS rating FROM `recomendation_place` LEFT JOIN `recomendation_rating` ON `recomendation_place`.`id`=`recomendation_rating`.`place_id_id` WHERE `recomendation_place`.id='" + str(
                pid) + "'")
        ob1 = cursor.fetchone()
        if len(ob1)==0:
            rtg = 0
        else:
            rtg = str(ob1[0])
        from django.db.models import Max
        ob2 = place.objects.get(id=pid)
        ob3=travel_agency.objects.filter(expid=ob2.eid).aggregate(Max('id'))
        res = travel_agency.objects.get(id=ob3['id__max'])
        print(res,"========================")
        data = {"bgt": 0, 'dur': 0, 'res': "no",'rtg':rtg,'ag':res.ta_name}
        r = json.dumps(data)
        return HttpResponse(r)

def booking2(request):
    pid=request.POST['pid']
    seat=request.POST['cmp']
    lid=request.POST['lid']
    ob=booking()
    ob.place_id = place.objects.get(id=pid)
    ob.no_of_seats= seat
    ob.date=datetime.today()
    ob.status='pending'
    ob.user_id=user.objects.get(login_id__id=lid)
    ob.save()
    data = {"task": "valid"}
    r = json.dumps(data)
    return HttpResponse(r)
def usersendcomplaint(request):
    taname=request.POST['tid']
    complaints=request.POST['cmp']
    lid=request.POST['lid']
    ob=complaint()
    ob.ta_id = travel_agency.objects.get(login_id__id=taname)
    ob.complaint= complaints
    ob.date=datetime.today()
    ob.reply='pending'
    ob.user_id=user.objects.get(login_id__id=lid)
    ob.save()
    data = {"task": "valid"}
    r = json.dumps(data)
    return HttpResponse(r)

def Userregistration(request):
    firstname=request.POST['fnm']
    lastname = request.POST['lnm']
    plc = request.POST['plc']
    pst = request.POST['pst']
    pin = request.POST['pin']
    ph = request.POST['ph']
    dob = request.POST['dob']
    username= request.POST['usr']
    password=request.POST['pw']
    lob = login()
    lob.username = username
    lob.password = password
    lob.type='user'
    lob.save()
    ob = user()
    ob.login_id = lob
    ob.first_name = firstname
    ob.last_name =  lastname
    ob.place = plc
    ob.post = pst
    ob.pin = pin
    ob.phone = ph
    ob.dob = dob
    ob.save()
    data={"task":"success"}
    r=json.dumps(data)
    return HttpResponse(r)

def usersearchnearbyplaces(request):
    # id = request.POST['tid']
    lati = request.POST['lati']
    longi = request.POST['longi']
    print(lati, longi, "=================")
    from django.db import connection
    cursor = connection.cursor()
    cursor.execute(
        "SELECT `recomendation_category`.`cat_name`,`recomendation_place`.*,(3959 * ACOS ( COS ( RADIANS('" + lati + "') ) * COS( RADIANS(`recomendation_place`.`latitude`) ) * COS( RADIANS(`recomendation_place`.longitude ) - RADIANS('" + longi + "') ) + SIN ( RADIANS('" + lati + "') ) * SIN( RADIANS(`recomendation_place`.latitude ) ))) AS user_distance FROM `recomendation_place` JOIN `recomendation_category`ON `recomendation_category`.`id`=`recomendation_place`.`cat_id_id` JOIN `recomendation_expert` ON `recomendation_expert`.`id`=`recomendation_place`.`eid_id` HAVING user_distance < 31.068")
    s = cursor.fetchall()
    data = []
    for i in s:
        row = {'lati': i[6], 'longi': i[7], "category": i[0], 'place': i[2],'pid':i[1],
               "photo": '/media/'+str(i[3]), "description": i[5]}
        data.append(row)
    r = json.dumps(data)
    print(r,"==================")
    return HttpResponse(r)

def usersearchplaces(request):
    # id = request.POST['tid']
    # print(id)
    ob = place.objects.all()
    data = []
    for i in ob:
        row = {'pid':i.id,'lati':i.latitude,'longi':i.longitude,"category": i.cat_id.cat_name, 'place':i.place_name,"photo": str(i.photo.url), "description": i.description
               }
        data.append(row)
    r = json.dumps(data)
    return HttpResponse(r)

def vrecommendation(request):
    lid = request.POST['lid']
    print(lid)
    from django.db import connection
    cursor = connection.cursor()
    res=recommendor(lid)
    ob=user.objects.get(login_id__id=lid)
    print(ob.id,"=====")
    cursor.execute("SELECT `recomendation_category`.`cat_name`,`recomendation_place`.* FROM `recomendation_place` JOIN `recomendation_category` ON `recomendation_category`.`id`=`recomendation_place`.`cat_id_id` WHERE `recomendation_place`.`id` IN(SELECT `place_id_id` FROM `recomendation_rating` WHERE `user_id_id` IN(" + res + ") ) AND `recomendation_place`.`id` NOT IN(SELECT `place_id_id` FROM `recomendation_rating` WHERE `user_id_id`='"+str(ob.id)+"')")
    s = cursor.fetchall()
    data = []
    for i in s:
        row = {'pid':i[1],'lati': i[6], 'longi': i[7], "category": i[0], 'place': i[2],
               "photo": '/media/'+str(i[3]), "description": i[5]
               }
        data.append(row)
    r = json.dumps(data)
    print(r,"==================")
    return HttpResponse(r)

def usersearchplaces2(request):
    # id = request.POST['tid']
    from django.db.models import Q
    name = request.POST['name']
    print(name)
    ob = place.objects.filter(Q(place_name__icontains=name)|Q(cat_id__cat_name__icontains=name))
    data = []
    for i in ob:
        row = {'pid':i.id,'lati':i.latitude,'longi':i.longitude,"category": i.cat_id.cat_name, 'place':i.place_name,"photo": str(i.photo.url), "description": i.description
               }
        data.append(row)
    r = json.dumps(data)
    return HttpResponse(r)

def userviewbookingstatus(request):
    id = request.POST['lid']
    print(id)
    ob = booking.objects.filter(user_id__login_id__id=id)
    data = []
    for i in ob:
        row = {"place": i.place_id.place_name, "date": str(i.date), "status": i.status
               }
        data.append(row)
    r = json.dumps(data)
    return HttpResponse(r)

def ViewNearByTravelAgencies(request):
    lati = request.POST['lati']
    longi = request.POST['longi']
    print(lati,longi,"=================")
    from django.db import connection
    cursor = connection.cursor()
    cursor.execute("SELECT `recomendation_expert`.`login_id_id`,`recomendation_travel_agency`.*,(3959 * ACOS ( COS ( RADIANS('"+lati+"') ) * COS( RADIANS(`recomendation_travel_agency`.latitude) ) * COS( RADIANS(`recomendation_travel_agency`.longitude ) - RADIANS('"+longi+"') ) + SIN ( RADIANS('"+lati+"') ) * SIN( RADIANS(`recomendation_travel_agency`.latitude ) ))) AS user_distance FROM `recomendation_travel_agency` JOIN `recomendation_expert` ON `recomendation_travel_agency`.`expid_id`=`recomendation_expert`.id  HAVING user_distance < 31.068")
    s=cursor.fetchall()
    data = []
    for i in s:
        row = {"Agency": i[2], "address": i[3], "phone": i[9], "email": i[6],
               'tid': i[11], 'eid': i[0]}
        data.append(row)
    r = json.dumps(data)
    print(r,"================================")
    return HttpResponse(r)

def travelagencies(request):
    ob = travel_agency.objects.all()
    data = []
    for i in ob:
        row = {"Agency": i.ta_name,"address": i.ta_place ,"phone": i.ta_phone, "email": i.ta_mail,'tid':i.login_id.id,'eid':i.expid.login_id.id}
        data.append(row)
    r = json.dumps(data)
    return HttpResponse(r)
def userviewcomplaints(request):
    id = request.POST['lid']
    ob = complaint.objects.filter(user_id__login_id__id=id)
    data = []
    for i in ob:
        row = {"cmp": i.complaint, "reply": i.reply, "date":str(i.date)}
        data.append(row)
    r = json.dumps(data)
    return HttpResponse(r)
def rtg_avg(request):
    id=request.POST['pid']
    from django.db import connection
    cursor = connection.cursor()
    cursor.execute("SELECT ROUND(AVG(`recomendation_rating`.`rating`),1) AS rating FROM `recomendation_place` LEFT JOIN `recomendation_rating` ON `recomendation_place`.`id`=`recomendation_rating`.`place_id_id` WHERE `recomendation_place`.id='"+str(id)+"'")
    ob = place.objects.all()
    data = []
    for i in ob:
        if i[0] is None:
            rtg=0
        else:
            rtg=i[0]
        row = {"rtg": rtg}
        data.append(row)
    r = json.dumps(data)
    return HttpResponse(r)
def vplace(request):
    ob = place.objects.all()
    data = []
    for i in ob:
        row = {"place": i.place_name, "pid": i.id}
        data.append(row)
    r = json.dumps(data)
    return HttpResponse(r)





























