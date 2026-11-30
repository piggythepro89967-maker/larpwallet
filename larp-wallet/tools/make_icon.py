from PIL import Image
im=Image.open("icon/icon.png").convert("RGBA")
w,h=im.size;m=min(w,h);l=(w-m)//2;t=(h-m)//2
im=im.crop((l,t,l+m,t+m)).resize((1024,1024),Image.LANCZOS)
bg=Image.new("RGB",(1024,1024),(0,0,0));bg.paste(im,mask=im.split()[3])  # iOS icons must have no alpha
bg.save("LarpWallet/Assets.xcassets/AppIcon.appiconset/AppIcon.png");print("icon ok")
