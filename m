Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5792606A682
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 09:09:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SNenrvq2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4FFCB1134DA;
	Fri, 18 Dec 2026 09:09:04 +0000 (UTC)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com
 [209.85.221.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 57D9811347F
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 22:35:56 +0000 (UTC)
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so1065171f8f.2
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 14:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797546955; x=1798151755; darn=lists.freedesktop.org;
 h=to:cc:date:message-id:subject:mime-version:content-type:from:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Maj8yqgI+VDDHfUBX+pSvlFJntdysc5GdR47vI9npPM=;
 b=SNenrvq2shJaIW4JwdLg9R5aEinfY2d45aE/0sEMH1vn30trMUDUHyAvXaNjejTDwE
 YbPXwxfuDgQgRZZ2a+m+aLb1G7Szj2Bsh6XlR4GXO9vj6gFyNEb69xthBWYQuFS7kugg
 DuEsezar0Wq5+NKmueZZRgBQhER6AQCqRv8iLEzLXLZYTk+0y7bzo/wQA13+r+bsbh6/
 ahUIbVeTcPifQTIMKw0nUqhj4Oz82k32O91tynwFdlWOHSzjTh3/LMm9Ap+2cOiyJs3a
 XvCy2Hgg5L62wGw2n6FMV9N/cK+Tx4e61wMCyvQcR99DrnnWfdtE6orhVF4mayjSSUqK
 zpzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797546955; x=1798151755;
 h=to:cc:date:message-id:subject:mime-version:content-type:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Maj8yqgI+VDDHfUBX+pSvlFJntdysc5GdR47vI9npPM=;
 b=MTRaoUH+TKIE9Qk7ibP1URKQ54n95S5R4h2Tu/WHA21SFJQx8KTSjLkCqpjsDtGxG5
 IOom4exL9PBK5l2/L3XJ0wBcn7FJL5KkmGQSTXS9KVq6mpAJTjjpQW48SDbr9MwO3Wv8
 H3Z5rjD/wOUlfFZV6h3uK9KqW2a9ssF4bKLFLhpHZuc+eax0B2QGLdfegHC5/knOjIdg
 xEHPSLq/QrobeAaYArvkM3OEFjKuVFSlDyaM9ggT2nV9vsD0e4y3H8WEb88nGBkUsbFz
 stR3+lvbwy8+cBYdC806Y0oBNg95y9oxbpC7aktJQIev0gRS/BhVykSlBvJSkeew8CqQ
 U3sg==
X-Forwarded-Encrypted: i=1;
 AL+hErFTbQI8OBX+SkIvyh2tZR4my7+nAKcHZK0tH9jBHPzZq0vihDBQxRSerL0F58ALGhtrSivowQ3S@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEecK1HliXPA0ni0Do3bo0PrAWoLROtQuWzgu4MY4AvoAnoJ5Wl
 k05QfVjcjckc03Dtsyv6aR6T/zUyFFwx5WQCDs32VEE44JgvBifgCNZo
X-Gm-Gg: AZFdTZdykp71aTjXd5kKYOMojpQlvApWkiny8G76QdYqyQy/GDvmCVF9BVxfUzMTckt
 GUbEGDCiSY4YUYmZYMhaMWxeDuKaGGguIb12DScHAe5Di1HNuEnGaq9K6YCIXZNO5Kbm9iotsWX
 wuwVCUiIZTHYJVxY4M2cICGiIeY2FZObJgnm2W8x6IXxl9XLl6Pa81IMcS4rV13PSBtYxRXp0gB
 Q8yMpTAJRlQn/cCzCiMGJXa2hY0zdvWIlQU/3WG4n62Ldo25BK1WWivcpBiPtWbo2QZC8Er9d5X
 IVQIOjByvPsq0DNEKKa+mDmUJE89gO6agMh+WxcZhtbhaUXLqsz+E5e77vEeI88Wc6EM5G6Eo5/
 +otcrI7Rf4dwpChw80JujfCKo6jFLbmusbJMY9xOE3kaMqkIj4JiF3u7ZwN/mGioQzKqjjYwYY3
 1a2GWXrgH6l2Erp+3DT3f5k+Doq7KtWcApN2TZFWbq68EYurXmYIHXnpkMLfxoR5WFS30vDy1mC
 b9mOEaF9cYazYCmkHzCthMCIF59WgopvHfgKdPikVBuNcPGzWvw4/aIfVsQx16d5gJ3ktFtPoe+
 /9G04ZIk2lIo4xLhiEzAm5C9dETa2RX/wiKkczo+EOes2pyf0IdbWIZFWSQmjyHP9IsJQiworUm
 taSnNJK5PE3b5108LmxbBZmUfIkppgdmCHg==
X-Received: by 2002:a05:6000:2306:b0:4a7:d4c9:ea03 with SMTP id
 ffacd0b85a97d-4ed6e066946mr81065f8f.6.1797546954434; 
 Thu, 17 Dec 2026 14:35:54 -0800 (PST)
Received: from smtpclient.apple (netacc-gpn-5-113-179.pool.yettel.hu.
 [84.225.113.179]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c327e6asm16154190f8f.35.2026.12.17.14.35.53
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Thu, 17 Dec 2026 14:35:53 -0800 (PST)
From: werdy27 <werdy77@gmail.com>
Content-Type: multipart/alternative;
 boundary="Apple-Mail=_56BDD47A-A424-4792-8EF2-386AFED1F062"
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH 6.18 0/2] drm/amdgpu/gfx9: deactivate all compute HQDs before
 MODE2 on APUs
Message-Id: <9080E24F-9AB0-4EBF-A718-E06F2F77EC0E@gmail.com>
Date: Thu, 17 Dec 2026 23:35:42 +0100
Cc: caberliner@gmail.com,
 amd-gfx@lists.freedesktop.org
To: stable@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Mailman-Approved-At: Fri, 18 Dec 2026 09:08:53 +0000
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--Apple-Mail=_56BDD47A-A424-4792-8EF2-386AFED1F062
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8

These two commits are in mainline but not in any stable tree, and gfx9 =
APUs (tested on an Aoostar WTR Pro with AMD Ryzen 7 5825U, Barcelo, pci =
id 1002:15E7, gfx_v9_0) keep wedging KFD after a MODE2 GPU reset without =
them:

  851fb23c38be drm/amdgpu/gfx9: deactivate all compute HQDs before MODE2 =
on APUs
  6aa8bc0cd6f3 drm/amdgpu/gfx9: deactivate the KIQ before MODE2 on APUs

Without them, after MODE2 the KFD-owned HQDs stay active and the next =
HIP program hangs with:

  qcm fence wait loop timeout expired
  The cp might be in an unrecoverable state due to an unsuccessful =
queues preemption
  process pid ... DQM create queue type 0 failed. ret -62

...repeating until reboot. Please backport to 6.18.68 and 7.3.

Patches attached (both apply cleanly on v6.18.68 and v7.3).

--=20
Zoltan Kovacs
=EF=BF=BC=EF=BF=BC=

--Apple-Mail=_56BDD47A-A424-4792-8EF2-386AFED1F062
Content-Type: multipart/mixed;
	boundary="Apple-Mail=_DEE243AB-9E9A-4689-BC2A-584D4205DD78"


--Apple-Mail=_DEE243AB-9E9A-4689-BC2A-584D4205DD78
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=us-ascii

<html aria-label=3D"message body"><head><meta http-equiv=3D"content-type" =
content=3D"text/html; charset=3Dus-ascii"></head><body =
style=3D"overflow-wrap: break-word; -webkit-nbsp-mode: space; =
line-break: after-white-space;"><div>These two commits are in mainline =
but not in any stable tree, and gfx9 APUs (tested on an Aoostar WTR Pro =
with AMD Ryzen 7 5825U, Barcelo, pci id 1002:15E7, gfx_v9_0) keep =
wedging KFD after a MODE2 GPU reset without =
them:</div><div><br></div><div><font face=3D"Andale Mono">&nbsp; =
851fb23c38be drm/amdgpu/gfx9: deactivate all compute HQDs before MODE2 =
on APUs</font></div><div><font face=3D"Andale Mono">&nbsp; 6aa8bc0cd6f3 =
drm/amdgpu/gfx9: deactivate the KIQ before MODE2 on =
APUs</font></div><div><br></div><div>Without them, after MODE2 the =
KFD-owned HQDs stay active and the next HIP program hangs =
with:</div><div><br></div><div><font face=3D"Andale Mono">&nbsp; qcm =
fence wait loop timeout expired</font></div><div><font face=3D"Andale =
Mono">&nbsp; The cp might be in an unrecoverable state due to an =
unsuccessful queues preemption</font></div><div><font face=3D"Andale =
Mono">&nbsp; process pid ... DQM create queue type 0 failed. ret =
-62</font></div><div><br></div><div>...repeating until reboot. Please =
backport to 6.18.68 and 7.3.</div><div><br></div><div>Patches attached =
(both apply cleanly on v6.18.68 and =
v7.3).</div><div><br></div><div><div>--&nbsp;</div><div>Zoltan =
Kovacs</div></div><div></div></body></html>=

--Apple-Mail=_DEE243AB-9E9A-4689-BC2A-584D4205DD78
Content-Disposition: attachment;
	filename=6aa8bc0cd6f3.patch
Content-Type: application/octet-stream;
	x-unix-mode=0644;
	name="6aa8bc0cd6f3.patch"
Content-Transfer-Encoding: quoted-printable

=46rom=206aa8bc0cd6f3d51df869ddb5201c062f6471f4c2=20Mon=20Sep=2017=20=
00:00:00=202001=0AFrom:=20Christoph=20Berliner=20<caberliner@gmail.com>=0A=
Date:=20Mon,=2030=20Nov=202026=2022:40:40=20+0100=0ASubject:=20[PATCH]=20=
drm/amdgpu/gfx9:=20deactivate=20the=20KIQ=20before=20MODE2=20on=20APUs=0A=
=0AMODE2=20does=20not=20reset=20the=20CP=20HQD=20registers=20on=20gfx9=20=
APUs.=20"drm/amdgpu/gfx9:=0Adeactivate=20all=20compute=20HQDs=20before=20=
MODE2=20on=20APUs"=20deactivates=20all=20compute=0AHQDs=20before=20MODE2=20=
except=20the=20KIQ,=20on=20the=20assumption=20that=0A=
gfx_v9_0_kiq_init_register()=20reprograms=20it=20on=20resume.=20It=20=
does,=20but=20the=0AKIQ=20HQD=20is=20then=20still=20active,=20so=20=
kiq_init_register()=20takes=20its=20"disable=0Athe=20queue=20if=20it's=20=
active"=20branch=20and=20issues=20CP_HQD_DEQUEUE_REQUEST=20right=0Aafter=20=
gfx_v9_0_cp_resume()=20has=20halted=20the=20MEC=20and=20put=20its=20=
pipes=20into=0Areset.=20Recovery=20itself=20succeeds,=20but=20the=20CP=20=
fetcher=20never=20becomes=20idle=0Aagain.=20Right=20after=20the=20KIQ=20=
setup=20CP_CPF_BUSY_STAT=20shows=20a=20pending=20HQD=0Amessage=20=
(HQD_MESSAGE_BUSY,=20HQD_ROQ_ALIGN_BUSY,=20HQD_ROQ_PQ_BUSY,=0A=
HQD_FETCHER_ARB_BUSY).=20=46rom=20then=20on=20CP_CPF_STATUS=20keeps=20=
HQD_BUSY,=0ACP_CPF_BUSY_STAT=20keeps=20=
HQD_ROQ_PQ_BUSY/HQD_FETCHER_ARB_BUSY=20and=20GRBM=0Areports=20CP_BUSY,=20=
while=20CP_STAT=20and=20CP_CPC_BUSY_STAT=20are=200=20and=20no=20HQD=20=
has=0Apending=20work.=20The=20RLC=20therefore=20never=20sees=20the=20GFX=20=
block=20idle:=20clock=0Agating=20and=20light=20sleep=20stay=20off=20=
(RLC_GPM_STAT),=20gpu_busy_percent=20reads=2099=0Aand=20the=20sclk=20=
stays=20at=20the=20top=20DPM=20level=20until=20the=20next=20reboot.=0A=0A=
On=20a=20fresh=20boot=20the=20KIQ=20HQD=20starts=20inactive=20and=20the=20=
CPF=20stays=20idle=20after=0Athe=20KIQ=20setup.=20Run=20the=20CAIL=20=
deinitialize=20sequence=20that=20is=20already=20used=0Awhen=20unbinding=20=
the=20driver=20(gfx_v9_0_kiq_fini_register())=20before=20MODE2=20on=0A=
APUs=20as=20well.=20The=20dequeue=20is=20then=20handled=20while=20the=20=
MEC=20is=20still=20running,=0Aexactly=20like=20on=20unbind,=20and=20the=20=
KIQ=20is=20set=20up=20after=20the=20reset=20the=20same=0Away=20as=20on=20=
boot.=20Nothing=20uses=20the=20KIQ=20after=20this=20point=20of=20gfx=20=
hw_fini=0Aduring=20a=20reset:=20KCQ=20unmapping=20and=20the=20GMC=20TLB=20=
flushes=20are=20skipped=20while=0Athe=20reset=20domain=20is=20locked,=20=
and=20KFD=20only=20uses=20the=20KIQ=20again=20in=20post-reset,=0Aafter=20=
it=20has=20been=20set=20up=20again.=0A=0ATested=20on=20Ryzen=205=205600G=20=
(Cezanne,=20gfx90c,=20GC=209.3.0),=20MEC=20firmware=200x1e3,=0AHWS=20=
enabled,=20amdgpu.noretry=3D1,=20with=20forced=20MODE2=20resets=20on=20=
an=20idle=20GPU=20via=0Aamdgpu_gpu_recover.=20Without=20this=20change=20=
the=20GPU=20stayed=20at=2099=20%=20/=20max=20sclk=0Aafter=20every=20=
reset=20(5=20forced=20resets,=20each=20from=20a=20fresh=20boot;=20one=20=
run=0Ainstrumented:=20CPF=20idle=20at=20the=20start=20of=20=
gfx_v9_0_hw_init()=20and=20busy=20right=0Aafter=20=
gfx_v9_0_kiq_resume()).=20With=20it=20(3=20forced=20resets,=20two=20of=20=
them=20in=20the=0Asame=20boot=20without=20a=20reboot=20in=20between):=20=
the=20KIQ=20HQD=20is=20inactive=20at=0Ahw_init,=20the=20CPF=20is=20idle=20=
after=20the=20KIQ=20setup,=20and=20after=20the=20resets=20the=20GPU=0A=
idles=20at=200=20%=20/=20400=20MHz=20as=20after=20boot,=20with=20=
RLC_GPM_STAT=20back=20to=20its=0Apre-reset=20value.=20HIP/rocBLAS=20and=20=
Vulkan=20work=20afterwards.=20Not=20tested=20on=0Aother=20gfx9=20APUs,=20=
and=20not=20tested=20with=20a=20reset=20after=20a=20real=20hang.=0A=0A=
Fixes:=20c3988a7ad479=20("drm/amdgpu/gfx9:=20Fix=20Ring=20and=20IB=20=
test=20fail=20after=20mode2")=0ACloses:=20=
https://gitlab.freedesktop.org/drm/amd/-/issues/6206=0AAssisted-by:=20=
Claude:Opus=205.5=0AReviewed-by:=20Alex=20Deucher=20=
<alexander.deucher@amd.com>=0ASigned-off-by:=20Christoph=20Berliner=20=
<caberliner@gmail.com>=0ASigned-off-by:=20Alex=20Deucher=20=
<alexander.deucher@amd.com>=0A(cherry=20picked=20from=20commit=20=
20f26c255b8269e346e9258954f721936f454a13)=0ACc:=20stable@vger.kernel.org=0A=
---=0A=20drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c=20|=2013=20++++++++++---=0A=
=201=20file=20changed,=2010=20insertions(+),=203=20deletions(-)=0A=0A=
diff=20--git=20a/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c=20=
b/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c=0Aindex=20=
67199f18ee4857..411aa5e6d280af=20100644=0A---=20=
a/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c=0A+++=20=
b/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c=0A@@=20-4115,7=20+4115,8=20@@=20=
static=20bool=20gfx_v9_0_deactivate_hqd(struct=20amdgpu_device=20*adev,=0A=
=20=20*=20active,=20because=20KFD=20cannot=20unmap/destroy=20them=20=
while=20the=20reset=20domain=20is=0A=20=20*=20locked.=20After=20MODE2=20=
the=20MEC=20then=20resumes=20with=20stale=20HQDs=20and=20the=20HWS=20no=0A=
=20=20*=20longer=20answers=20(qcm=20fence=20timeout=20on=20the=20next=20=
KFD=20queue).=20Deactivate=20every=0A-=20*=20active=20HQD=20of=20all=20=
MECs=20except=20the=20KIQ,=20which=20is=20reprogrammed=20on=20resume.=0A=
+=20*=20active=20HQD=20of=20all=20MECs=20except=20the=20KIQ,=20which=20=
gfx_v9_0_hw_fini()=20deactivates=0A+=20*=20separately=20with=20the=20=
CAIL=20deinitialize=20sequence.=0A=20=20*/=0A=20static=20void=20=
gfx_v9_0_deactivate_all_hqd(struct=20amdgpu_device=20*adev)=0A=20{=0A@@=20=
-4185,9=20+4186,15=20@@=20static=20int=20gfx_v9_0_hw_fini(struct=20=
amdgpu_ip_block=20*ip_block)=0A=20=09=09=
gfx_v9_0_deactivate_all_hqd(adev);=0A=20=0A=20=09/*=20Use=20deinitialize=20=
sequence=20from=20CAIL=20when=20unbinding=20device=20from=20driver,=0A-=09=
=20*=20otherwise=20KIQ=20is=20hanging=20when=20binding=20back=0A+=09=20*=20=
otherwise=20KIQ=20is=20hanging=20when=20binding=20back.=20MODE2=20does=20=
not=20reset=20the=0A+=09=20*=20HQD=20registers=20on=20APUs=20either,=20=
so=20do=20the=20same=20before=20MODE2:=20otherwise=0A+=09=20*=20the=20=
KIQ=20HQD=20is=20still=20active=20after=20the=20reset,=20=
kiq_init_register()=0A+=09=20*=20dequeues=20it=20while=20the=20MEC=20is=20=
halted,=20and=20the=20CPF=20stays=20busy,=20so=20GFX=0A+=09=20*=20never=20=
goes=20idle=20again=20until=20reboot.=0A=20=09=20*/=0A-=09if=20=
(!amdgpu_in_reset(adev)=20&&=20!adev->in_suspend)=20{=0A+=09if=20=
((!amdgpu_in_reset(adev)=20&&=20!adev->in_suspend)=20||=0A+=09=20=20=20=20=
((adev->flags=20&=20AMD_IS_APU)=20&&=20amdgpu_in_reset(adev)=20&&=0A+=09=20=
=20=20=20=20amdgpu_asic_reset_method(adev)=20=3D=3D=20=
AMD_RESET_METHOD_MODE2))=20{=0A=20=09=09mutex_lock(&adev->srbm_mutex);=0A=
=20=09=09soc15_grbm_select(adev,=20adev->gfx.kiq[0].ring.me,=0A=20=09=09=09=
=09adev->gfx.kiq[0].ring.pipe,=0A=

--Apple-Mail=_DEE243AB-9E9A-4689-BC2A-584D4205DD78
Content-Transfer-Encoding: 7bit
Content-Type: text/html;
	charset=us-ascii

<html aria-label="message body"><body style="overflow-wrap: break-word; -webkit-nbsp-mode: space; line-break: after-white-space;"><head><meta http-equiv="content-type" content="text/html; charset=us-ascii"></head><div></div></body></html>
--Apple-Mail=_DEE243AB-9E9A-4689-BC2A-584D4205DD78
Content-Disposition: attachment;
	filename=851fb23c38be.patch
Content-Type: application/octet-stream;
	x-unix-mode=0644;
	name="851fb23c38be.patch"
Content-Transfer-Encoding: quoted-printable

=46rom=20851fb23c38be595f9255a4245a0c3c38869f0d36=20Mon=20Sep=2017=20=
00:00:00=202001=0AFrom:=20Christoph=20Berliner=20<caberliner@gmail.com>=0A=
Date:=20Sat,=2021=20Nov=202026=2007:46:05=20+0100=0ASubject:=20[PATCH]=20=
drm/amdgpu/gfx9:=20deactivate=20all=20compute=20HQDs=20before=20MODE2=20=
on=0A=20APUs=0A=0AMODE2=20does=20not=20reset=20the=20CP=20HQD=20=
registers=20on=20gfx9=20APUs.=20Commit=0Ac3988a7ad479=20=
("drm/amdgpu/gfx9:=20Fix=20Ring=20and=20IB=20test=20fail=20after=20=
mode2")=0Adeactivates=20the=20HQDs=20of=20the=20kernel=20compute=20=
queues=20before=20MODE2,=20but=20the=0AHQDs=20owned=20by=20KFD=20stay=20=
active=20as=20well:=0A=0A-=20the=20HIQ=20is=20never=20destroyed=20during=20=
a=20GPU=20reset,=20because=0A=20=20kq_uninitialize()=20skips=20=
destroy_mqd()=20when=20it=20cannot=20take=20the=20reset=0A=20=20domain=20=
semaphore,=20which=20amdgpu_device_gpu_recover()=20holds=20for=20write=0A=
=20=20before=20calling=20amdgpu_amdkfd_pre_reset(),=20and=20=
kgd_gfx_v9_hqd_destroy()=0A=20=20bails=20out=20with=20-EIO=20while=20=
amdgpu_in_reset()=20anyway;=0A-=20user=20queues=20mapped=20by=20the=20=
HWS=20stay=20active=20when=20the=20preceding=20unmap=0A=20=20failed=20=
(which=20is=20the=20usual=20reason=20for=20the=20reset).=0A=0AAfter=20=
MODE2=20the=20MEC=20is=20unhalted=20with=20the=20stale=20HIQ.=20The=20=
reset=20reports=0Asuccess=20and=20graphics/KCQs=20work=20again,=20but=20=
the=20HWS=20no=20longer=20answers:=0Athe=20next=20KFD=20queue=20creation=20=
runs=20into=0A=0A=20=20amdgpu:=20qcm=20fence=20wait=20loop=20timeout=20=
expired=0A=20=20amdgpu:=20The=20cp=20might=20be=20in=20an=20=
unrecoverable=20state=20due=20to=20an=20unsuccessful=20queues=20=
preemption=0A=20=20amdgpu:=20process=20pid=20...=20DQM=20create=20queue=20=
type=200=20failed.=20ret=20-62=0A=0Awhich=20triggers=20another=20reset,=20=
and=20KFD=20stays=20unusable=20until=20reboot.=0A=0ADeactivate=20every=20=
active=20HQD=20of=20all=20MECs=20before=20MODE2=20instead=20of=20only=0A=
the=20KCQs,=20except=20the=20KIQ,=20which=20gfx_v9_0_kiq_init_register()=0A=
reprograms=20on=20resume.=20The=20KIQ=20is=20also=20identified=20by=20=
its=20MQD=20address,=0Abecause=20at=20least=20on=20Renoir=20the=20HQD=20=
registers=20of=20MEC2=20pipes=202/3=20read=20back=20as=0Athose=20of=20=
pipes=200/1=20and=20the=20KIQ=20would=20otherwise=20get=20a=20dequeue=20=
request=0Athrough=20the=20alias.=20amdgpu_gfx_kiq_acquire()=20already=20=
avoids=20MEC2=20pipes=0A2/3=20for=20the=20KIQ,=20so=20this=20is=20likely=20=
not=20Renoir=20specific.=0A=0AWhile=20at=20it,=20fix=20the=20timeout=20=
check=20of=20the=20dequeue=20loop:=20it=20polled=20for=0A=
adev->usec_timeout=20iterations=20but=20compared=20the=20counter=20=
against=0AAMDGPU_MAX_USEC_TIMEOUT.=20Both=20are=20equal=20by=20default,=20=
but=20with=0Aamdgpu_emu_mode=20usec_timeout=20is=2010x=20larger=20and=20=
the=20manual=0ACP_HQD_ACTIVE=3D0=20fallback=20was=20never=20reached.=0A=0A=
Tested=20on=20Ryzen=205=205600G=20(Cezanne,=20gfx90c,=20GC=209.3.0),=20=
MEC=20firmware=0A0x1e3,=20HWS=20enabled,=20amdgpu.noretry=3D1.=20An=20=
instrumented=20build=20used=20the=0Aold=20path=20for=20the=20first=20=
MODE2=20and=20the=20new=20one=20afterwards=20(same=20boot):=0Awith=20the=20=
old=20path=20the=20HIQ=20was=20still=20ACTIVE=20with=20its=20old=20=
MQD/PQ=20after=0Athe=20reset=20and=20the=20next=20HIP=20program=20hung=20=
the=20GPU;=20with=20the=20new=20path=0Aonly=20the=20KIQ=20was=20active=20=
at=20resume=20and=20HIP/rocBLAS=20tests=20passed.=20Loaded=0Aat=20boot,=20=
a=20requested=20reset=20deactivated=209=20HQDs=20(8=20KCQs=20+=20HIQ),=20=
skipped=0Athe=20KIQ=20seen=20through=20the=20pipe=20alias,=20and=20=
HIP/rocBLAS=20tests=20passed=0Abefore=20and=20after=20the=20reset.=20Not=20=
tested=20on=20other=20gfx9=20APUs.=0A=0AFixes:=20c3988a7ad479=20=
("drm/amdgpu/gfx9:=20Fix=20Ring=20and=20IB=20test=20fail=20after=20=
mode2")=0ACloses:=20https://gitlab.freedesktop.org/drm/amd/-/issues/6177=0A=
Assisted-by:=20Claude=20Code=0AReviewed-by:=20Alex=20Deucher=20=
<alexander.deucher@amd.com>=0ASigned-off-by:=20Christoph=20Berliner=20=
<caberliner@gmail.com>=0ASigned-off-by:=20Alex=20Deucher=20=
<alexander.deucher@amd.com>=0A(cherry=20picked=20from=20commit=20=
af33373b09502de5f736ff91d6fde24a974d9f89)=0ACc:=20stable@vger.kernel.org=0A=
---=0A=20drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c=20|=2098=20=
+++++++++++++++++++--------=0A=201=20file=20changed,=2069=20=
insertions(+),=2029=20deletions(-)=0A=0Adiff=20--git=20=
a/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c=20=
b/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c=0Aindex=20=
ae1d94c5f52829..67199f18ee4857=20100644=0A---=20=
a/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c=0A+++=20=
b/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c=0A@@=20-4081,39=20+4081,79=20@@=20=
static=20int=20gfx_v9_0_hw_init(struct=20amdgpu_ip_block=20*ip_block)=0A=20=
=09return=20r;=0A=20}=0A=20=0A-static=20void=20=
gfx_v9_0_deactivate_kcq_hqd(struct=20amdgpu_device=20*adev)=0A+/*=20=
caller=20must=20hold=20srbm_mutex=20and=20have=20selected=20=
me/pipe/queue=20*/=0A+static=20bool=20gfx_v9_0_deactivate_hqd(struct=20=
amdgpu_device=20*adev,=0A+=09=09=09=09=20=20=20=20u32=20me,=20u32=20=
pipe,=20u32=20queue)=0A=20{=0A-=09amdgpu_gfx_rlc_enter_safe_mode(adev,=20=
0);=0A-=09for=20(int=20i=20=3D=200;=20i=20<=20=
adev->gfx.num_compute_rings;=20i++)=20{=0A-=09=09u32=20tmp;=0A-=09=09=
struct=20amdgpu_ring=20*ring=20=3D=20&adev->gfx.compute_ring[i];=0A+=09=
int=20j;=0A=20=0A-=09=09mutex_lock(&adev->srbm_mutex);=0A-=09=09=
soc15_grbm_select(adev,=20ring->me,=20ring->pipe,=20ring->queue,=200,=20=
0);=0A-=09=09tmp=20=3D=20RREG32_SOC15(GC,=200,=20mmCP_HQD_ACTIVE);=0A-=09=
=09/*=20disable=20the=20queue=20if=20it's=20active=20*/=0A-=09=09if=20=
(tmp=20&=20CP_HQD_ACTIVE__ACTIVE_MASK)=20{=0A-=09=09=09int=20j;=0A-=0A-=09=
=09=09WREG32_SOC15(GC,=200,=20mmCP_HQD_DEQUEUE_REQUEST,=201);=0A-=09=09=09=
for=20(j=20=3D=200;=20j=20<=20adev->usec_timeout;=20j++)=20{=0A-=09=09=09=
=09tmp=20=3D=20RREG32_SOC15(GC,=200,=20mmCP_HQD_ACTIVE);=0A-=09=09=09=09=
if=20(!(tmp=20&=20CP_HQD_ACTIVE__ACTIVE_MASK))=0A-=09=09=09=09=09break;=0A=
-=09=09=09=09udelay(1);=0A-=09=09=09}=0A-=09=09=09if=20(j=20=3D=3D=20=
AMDGPU_MAX_USEC_TIMEOUT)=20{=0A-=09=09=09=09DRM_DEBUG("comp_%u_%u_%u=20=
dequeue=20request=20failed.\n",=0A-=09=09=09=09=09=09=09ring->me,=20=
ring->pipe,=20ring->queue);=0A-=09=09=09=09/*=20Manual=20disable=20if=20=
dequeue=20request=20times=20out=20*/=0A-=09=09=09=09WREG32_SOC15(GC,=20=
0,=20mmCP_HQD_ACTIVE,=200);=0A+=09/*=20disable=20the=20queue=20if=20it's=20=
active=20*/=0A+=09if=20(!(RREG32_SOC15(GC,=200,=20mmCP_HQD_ACTIVE)=20&=20=
CP_HQD_ACTIVE__ACTIVE_MASK))=0A+=09=09return=20false;=0A+=0A+=09=
WREG32_SOC15(GC,=200,=20mmCP_HQD_DEQUEUE_REQUEST,=201);=0A+=09for=20(j=20=
=3D=200;=20j=20<=20adev->usec_timeout;=20j++)=20{=0A+=09=09if=20=
(!(RREG32_SOC15(GC,=200,=20mmCP_HQD_ACTIVE)=20&=0A+=09=09=20=20=20=20=20=20=
CP_HQD_ACTIVE__ACTIVE_MASK))=0A+=09=09=09break;=0A+=09=09udelay(1);=0A+=09=
}=0A+=09if=20(j=20=3D=3D=20adev->usec_timeout)=20{=0A+=09=09=
dev_dbg(adev->dev,=20"comp_%u_%u_%u=20dequeue=20request=20failed.\n",=0A=
+=09=09=09me,=20pipe,=20queue);=0A+=09=09/*=20Manual=20disable=20if=20=
dequeue=20request=20times=20out=20*/=0A+=09=09WREG32_SOC15(GC,=200,=20=
mmCP_HQD_ACTIVE,=200);=0A+=09}=0A+=09WREG32_SOC15(GC,=200,=20=
mmCP_HQD_DEQUEUE_REQUEST,=200);=0A+=0A+=09return=20true;=0A+}=0A+=0A+/*=0A=
+=20*=20MODE2=20does=20not=20reset=20the=20CP=20HQD=20registers=20on=20=
gfx9=20APUs.=20Besides=20the=20KCQs,=0A+=20*=20the=20HQDs=20owned=20by=20=
KFD=20(HIQ=20and=20the=20user=20queues=20mapped=20by=20the=20HWS)=20also=20=
stay=0A+=20*=20active,=20because=20KFD=20cannot=20unmap/destroy=20them=20=
while=20the=20reset=20domain=20is=0A+=20*=20locked.=20After=20MODE2=20=
the=20MEC=20then=20resumes=20with=20stale=20HQDs=20and=20the=20HWS=20no=0A=
+=20*=20longer=20answers=20(qcm=20fence=20timeout=20on=20the=20next=20=
KFD=20queue).=20Deactivate=20every=0A+=20*=20active=20HQD=20of=20all=20=
MECs=20except=20the=20KIQ,=20which=20is=20reprogrammed=20on=20resume.=0A=
+=20*/=0A+static=20void=20gfx_v9_0_deactivate_all_hqd(struct=20=
amdgpu_device=20*adev)=0A+{=0A+=09struct=20amdgpu_ring=20*kiq_ring=20=3D=20=
&adev->gfx.kiq[0].ring;=0A+=09u64=20kiq_mqd_addr=20=3D=20=
kiq_ring->mqd_gpu_addr=20&=20~0x3ULL;=0A+=09u32=20me,=20pipe,=20queue,=20=
n=20=3D=200;=0A+=09u64=20mqd_addr;=0A+=0A+=09=
amdgpu_gfx_rlc_enter_safe_mode(adev,=200);=0A+=09=
mutex_lock(&adev->srbm_mutex);=0A+=09for=20(me=20=3D=201;=20me=20<=3D=20=
adev->gfx.mec.num_mec;=20me++)=20{=0A+=09=09for=20(pipe=20=3D=200;=20=
pipe=20<=20adev->gfx.mec.num_pipe_per_mec;=20pipe++)=20{=0A+=09=09=09for=20=
(queue=20=3D=200;=20queue=20<=20adev->gfx.mec.num_queue_per_pipe;=0A+=09=09=
=09=20=20=20=20=20queue++)=20{=0A+=09=09=09=09if=20(me=20=3D=3D=20=
kiq_ring->me=20&&=20pipe=20=3D=3D=20kiq_ring->pipe=20&&=0A+=09=09=09=09=20=
=20=20=20queue=20=3D=3D=20kiq_ring->queue)=0A+=09=09=09=09=09continue;=0A=
+=09=09=09=09soc15_grbm_select(adev,=20me,=20pipe,=20queue,=200,=200);=0A=
+=09=09=09=09/*=0A+=09=09=09=09=20*=20At=20least=20on=20Renoir=20the=20=
HQD=20registers=20of=20MEC2=0A+=09=09=09=09=20*=20pipes=202/3=20read=20=
back=20as=20those=20of=20pipes=200/1,=20so=0A+=09=09=09=09=20*=20the=20=
KIQ=20shows=20up=20a=20second=20time.=20Skip=20it=20by=20its=0A+=09=09=09=
=09=20*=20MQD=20address=20instead=20of=20sending=20it=20a=20dequeue.=0A+=09=
=09=09=09=20*/=0A+=09=09=09=09mqd_addr=20=3D=20((u64)RREG32_SOC15(GC,=20=
0,=20mmCP_MQD_BASE_ADDR_HI)=20<<=2032)=20|=0A+=09=09=09=09=09=20=20=20=
RREG32_SOC15(GC,=200,=20mmCP_MQD_BASE_ADDR);=0A+=09=09=09=09if=20=
(mqd_addr=20=3D=3D=20kiq_mqd_addr)=0A+=09=09=09=09=09continue;=0A+=09=09=09=
=09if=20(gfx_v9_0_deactivate_hqd(adev,=20me,=20pipe,=20queue))=0A+=09=09=09=
=09=09n++;=0A=20=09=09=09}=0A-=09=09=09WREG32_SOC15(GC,=200,=20=
mmCP_HQD_DEQUEUE_REQUEST,=200);=0A=20=09=09}=0A-=09=09=
soc15_grbm_select(adev,=200,=200,=200,=200,=200);=0A-=09=09=
mutex_unlock(&adev->srbm_mutex);=0A=20=09}=0A+=09soc15_grbm_select(adev,=20=
0,=200,=200,=200,=200);=0A+=09mutex_unlock(&adev->srbm_mutex);=0A=20=09=
amdgpu_gfx_rlc_exit_safe_mode(adev,=200);=0A+=0A+=09dev_dbg(adev->dev,=20=
"deactivated=20%u=20active=20compute=20HQDs=20before=20MODE2\n",=20n);=0A=
=20}=0A=20=0A=20static=20int=20gfx_v9_0_hw_fini(struct=20amdgpu_ip_block=20=
*ip_block)=0A@@=20-4141,8=20+4181,8=20@@=20static=20int=20=
gfx_v9_0_hw_fini(struct=20amdgpu_ip_block=20*ip_block)=0A=20=09}=0A=20=0A=
=20=09if=20((adev->flags=20&=20AMD_IS_APU)=20&&=20amdgpu_in_reset(adev)=20=
&&=0A-=09=09amdgpu_asic_reset_method(adev)=20=3D=3D=20=
AMD_RESET_METHOD_MODE2)=0A-=09=09gfx_v9_0_deactivate_kcq_hqd(adev);=0A+=09=
=20=20=20=20amdgpu_asic_reset_method(adev)=20=3D=3D=20=
AMD_RESET_METHOD_MODE2)=0A+=09=09gfx_v9_0_deactivate_all_hqd(adev);=0A=20=
=0A=20=09/*=20Use=20deinitialize=20sequence=20from=20CAIL=20when=20=
unbinding=20device=20from=20driver,=0A=20=09=20*=20otherwise=20KIQ=20is=20=
hanging=20when=20binding=20back=0A=

--Apple-Mail=_DEE243AB-9E9A-4689-BC2A-584D4205DD78
Content-Transfer-Encoding: 7bit
Content-Type: text/html;
	charset=us-ascii

<html aria-label="message body"><head><meta http-equiv="content-type" content="text/html; charset=us-ascii"></head><body style="overflow-wrap: break-word; -webkit-nbsp-mode: space; line-break: after-white-space;"><div></div></body></html>
--Apple-Mail=_DEE243AB-9E9A-4689-BC2A-584D4205DD78--

--Apple-Mail=_56BDD47A-A424-4792-8EF2-386AFED1F062--
