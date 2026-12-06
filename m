Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7A9A606A31F
	for <amd-gfx@archiver.kernel.org>; Sun,  6 Dec 2026 01:01:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=U3CIUw12
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 71D5A10E03C;
	Sun,  6 Dec 2026 01:01:16 +0000 (UTC)
Received: from mx3.wp.pl (mx3.wp.pl [212.77.101.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2FF4410E03C
 for <amd-gfx@lists.freedesktop.org>; Sun,  6 Dec 2026 01:01:09 +0000 (UTC)
Received: (wp-smtpd smtp.wp.pl 36379 invoked from network);
 6 Dec 2026 02:01:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
 t=1796518867; bh=qATH/SmPaRZTBI2zDNl3XfJSyqn/rqo4A5FxpRHOGjw=;
 h=Subject:From:To;
 b=U3CIUw12ytFcOKRsfZQ4hy/k2c9v2+HS2scovtpBjFWm++e5yj4Lys3Rt9j6q1ijx
 H9Op2Tv765HReEeEpe7hwKwMp1uo65J0u4DENab5DvuoznrfwfMvQBpHUB4iaZma2z
 KjI2OMCttW/gagg5ndqWwJ0VU3piV/jFN30NC2C+A22XKDMW4Ey77en8bq9KfeubfH
 RqYKVOJc7gdyJbUAaHsPxHMDEn/M+18yjf0bsrzggN1DZPrR8CF7AdLQDOTZrmKIyn
 SqAJET3c2MU0XdEmrAzQ3JPt41xLFRa9lB7t5F14ZcmhrjSdUBlKvWzmwduSvFSZYj
 h17auqeka0t0A==
Received: from localhost (localhost [83.24.11.160])
 (envelope-sender <zbyszekx2026@wp.pl>)
 by smtp.wp.pl (WP-SMTPD) with SMTP
 for <amd-gfx@lists.freedesktop.org>; 6 Dec 2026 02:01:07 +0100
Content-Type: multipart/alternative; boundary="2LKXLDFXAQUAONQNRDIYAnhgwp"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: GWP-Draft
X-FactoryStamp: H---
Date: Sun, 06 Dec 2026 02:01:05 +0100
X-Draft-Variant: reply
X-Draft-Parentmailid: 114847e6df218e767ef7db01
X-Draft-Contenttype: text/html
Priority: normal
Subject: =?UTF-8?Q?Odp=3A_Radeon_r600_driver_problem=3A_reject_strides_it_can=27t_handle=2E_Old_AMD_=28r600=29_silently_renders_garbage_instead=2C_while_newer_AMD_drivers_reject_them_properly=2E?=
From: =?UTF-8?Q?zbyszekx2026=40wp=2Epl?= <zbyszekx2026@wp.pl>
To: amd-gfx <amd-gfx@lists.freedesktop.org>
Message-ID: <8d57ff82e4e94ee09c10671a2a1f2524@grupawp.pl>
In-Reply-To: <<d7810e2ed7d04f58aa51b6979250323b@grupawp.pl>>
References: <d7810e2ed7d04f58aa51b6979250323b@grupawp.pl>
X-WP-MailID: ac65c8acb2de2c11ed512e58c97bb11e
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 0000010 [kXP0]                               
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

--2LKXLDFXAQUAONQNRDIYAnhgwp
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

[AMD/ATI] Trinity [Radeon HD 7640G] [1002:9903] AMD ARUBA on Linux Fedora 4=
5 KDE plasma 6.8.3 skeleton 6.32.0 qt 6.11.2 kernel 7.3.6-300.fc45.x86_64 p=
latform Wayland  This is how this error looks like in dmesg: [ 3219.433001]=
 radeon 0000:00:01.0: evergreen_surface_check_linear_aligned:216 texture pi=
tch 344 invalid must be aligned with 64 [ 3219.433019] radeon 0000:00:01.0:=
 evergreen_cs_track_validate_texture:833 texture invalid 0x055c0a81 0x10000=
2ff 0x060a0000 0x00000000 0x00000000 0x8002001a [ 3219.433031] [drm:radeon_=
cs_ioctl [radeon]]  ERROR  Invalid command stream !  Workaround for Firefox=
/Thunderbord 161.0 is to disable Wayland and use xWayland by placing MOZ_EN=
ABLE_WAYLAND=3D0 before firefox or thunderbird command: MOZ_ENABLE_WAYLAND=
=3D0 firefox MOZ_ENABLE_WAYLAND=3D0 thunderbird or you can export MOZ_ENABL=
E_WAYLAND=3D0 to keep using FireFox or Thunderbird from K menu.  greetings,=
 Zbigniew Luszpinski  
       
        
         
           Dnia 05 grudnia 2026 15:58 
           zbyszekx2026@wp.pl &lt; zbyszekx2026@wp.pl &gt;  napisa=C5=82(a)=
:
         
      
         Hello,  Recently Firefox/Thunderbird 161.0 were released. This ver=
sion 161.0 caused graphical gliches, screen garbage and screen flicker when=
 Settings menu icon was clicked. But only on r600 driver. Later radeonsi dr=
iver works great in this situation. In bugreport  bugzilla.mozilla.org http=
s://bugzilla.mozilla.org/show_bug.cgi?id=3D2098396  it was found and fixed =
upstream. But this error happened because it was driver dependent. Here is =
root cause of this problem:  bugzilla.mozilla.org https://bugzilla.mozilla.=
org/show_bug.cgi?id=3D2088923#c9 Quote:  Unfortunately this is a KDE proble=
m: kwin relies on the driver to reject strides it can&#39;t handle, and old=
 AMD (r600) silently renders garbage instead, while newer AMD drivers rejec=
t them properly. EndQuote  For me it does not look like KDE issue but r600 =
driver bug. Can you please fix r600 (and maybe older too if needed) to corr=
ectly reject strides it can&#39;t handle like newer AMD drivers do?  I repr=
oduced this issue on: Linux Fedora 45 on Laptop HP ProBook 455 G1 H0W28EA f=
irefox-161.0-1.fc45.x86_64 Linux 7.3.6-300.fc45.x86_64 #1 SMP PREEMPT_DYNAM=
IC Mesa -- AMD ARUBA (DRM 2.51.0 / 7.3.6-300.fc45.x86_64) 0x1002(AMD) 0x990=
3 (ARUBA) mesa/r600 26.2.7.0 screen 1366x768@60Hz scales:1.000000|1.000000 =
SDR OpenGL 4.6 (Core Profile) Mesa 26.2.7 [AMD/ATI] Trinity [Radeon HD 7640=
G] [1002:9903] AMD ARUBA on Linux Fedora 45 KDE plasma 6.8.3 skeleton 6.32.=
0 qt 6.11.2 kernel 7.3.6-300.fc45.x86_64 platform Wayland   Verifed that th=
is problem does not exist on my: Suse Tumbleweed KDE 6.8.3 skeleton 6.32.0 =
Qt 6.12.1 platform Wayland on Laptop HP Pavilion 15-cw1000nw 6VL43EA Mozill=
aFirefox-161.0-1.1.x86_64 Linux 7.3.7-1-default #1 SMP PREEMPT_DYNAMIC AMD =
-- AMD Radeon Vega 6 Graphics (radeonsi, raven, ACO, DRM 3.64, 7.3.7-1-defa=
ult) OpenGL 4.6 (Core Profile) Mesa 26.2.8 [AMD/ATI] Picasso/Raven 2 [Radeo=
n Vega Series / Radeon Vega Mobile Series] [1002:15d8] (rev c3)  greetings,=
 Zbigniew Luszpinski=0D

--2LKXLDFXAQUAONQNRDIYAnhgwp
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html; charset=UTF-8

<p>[AMD/ATI] Trinity [Radeon HD 7640G] [1002:9903] AMD ARUBA on Linux Fedor=
a 45 KDE plasma 6.8.3 skeleton 6.32.0 qt 6.11.2 kernel 7.3.6-300.fc45.x86_6=
4 platform Wayland </p><p>This is how this error looks like in dmesg:</p><p=
>[ 3219.433001] radeon 0000:00:01.0: evergreen_surface_check_linear_aligned=
:216 texture pitch 344 invalid must be aligned with 64</p><p>[ 3219.433019]=
 radeon 0000:00:01.0: evergreen_cs_track_validate_texture:833 texture inval=
id 0x055c0a81 0x100002ff 0x060a0000 0x00000000 0x00000000 0x8002001a</p><p>=
[ 3219.433031] [drm:radeon_cs_ioctl [radeon]] <em>ERROR</em> Invalid comman=
d stream !</p><p><br></p><p>Workaround for Firefox/Thunderbord 161.0 is to =
disable Wayland and use xWayland by placing MOZ_ENABLE_WAYLAND=3D0 before f=
irefox or thunderbird command:</p><p>MOZ_ENABLE_WAYLAND=3D0 firefox</p><p>M=
OZ_ENABLE_WAYLAND=3D0 thunderbird</p><p>or you can export MOZ_ENABLE_WAYLAN=
D=3D0 to keep using FireFox or Thunderbird from K menu.</p><p><br></p><p>gr=
eetings,</p><p>Zbigniew Luszpinski</p><p><br></p><div class=3D"nh_extra">
      <blockquote style=3D"padding-top: 12px;" class=3D"nh_qoute">
        
        <p style=3D"padding-bottom: 12px;">
          <strong>Dnia 05 grudnia 2026 15:58</strong>
          <span style=3D"margin-left: 4px;">zbyszekx2026@wp.pl &lt; zbyszek=
x2026@wp.pl &gt;</span> napisa=C5=82(a):
        </p>
      
        <div id=3D"gwp5b9374ff"><div id=3D"gwp5b9374ffh"><div class=3D"gwp5=
b9374ffb" data-message-body=3D"true" data-color-mode=3D"light"><p>Hello,</p=
><p><br></p><p>Recently Firefox/Thunderbird 161.0 were released. This versi=
on 161.0 caused graphical gliches, screen garbage and screen flicker when S=
ettings menu icon was clicked. But only on r600 driver. Later radeonsi driv=
er works great in this situation. In bugreport <a href=3D"https://bugzilla.=
mozilla.org/show_bug.cgi?id=3D2098396" rel=3D"noopener noreferrer nofollow"=
 target=3D"_blank" =3D"">https://bugzilla.mozilla.org/show_bug.cgi?id=3D209=
8396</a> it was found and fixed upstream. But this error happened because i=
t was driver dependent. Here is root cause of this problem: <a href=3D"http=
s://bugzilla.mozilla.org/show_bug.cgi?id=3D2088923#c9" rel=3D"noopener nore=
ferrer nofollow" target=3D"_blank" =3D"">https://bugzilla.mozilla.org/show_=
bug.cgi?id=3D2088923#c9</a></p><p>Quote: </p><p>Unfortunately this is a KDE=
 problem: kwin relies on the driver to reject strides it can't handle, and =
old AMD (r600) silently renders garbage instead, while newer AMD drivers re=
ject them properly.</p><p>EndQuote</p><p><br></p><p>For me it does not look=
 like KDE issue but r600 driver bug. Can you please fix r600 (and maybe old=
er too if needed) to correctly reject strides it can't handle like newer AM=
D drivers do?</p><p><br></p><p>I reproduced this issue on:</p><p>Linux Fedo=
ra 45 on Laptop HP ProBook 455 G1 H0W28EA</p><p>firefox-161.0-1.fc45.x86_64=
</p><p>Linux 7.3.6-300.fc45.x86_64 #1 SMP PREEMPT_DYNAMIC</p><p>Mesa -- AMD=
 ARUBA (DRM 2.51.0 / 7.3.6-300.fc45.x86_64) 0x1002(AMD) 0x9903 (ARUBA) mesa=
/r600 26.2.7.0 screen 1366x768@60Hz scales:1.000000|1.000000 SDR</p><p>Open=
GL 4.6 (Core Profile) Mesa 26.2.7</p><p>[AMD/ATI] Trinity [Radeon HD 7640G]=
 [1002:9903] AMD ARUBA on Linux Fedora 45 KDE plasma 6.8.3 skeleton 6.32.0 =
qt 6.11.2 kernel 7.3.6-300.fc45.x86_64 platform Wayland </p><p><br></p><p>V=
erifed that this problem does not exist on my:</p><p>Suse Tumbleweed KDE 6.=
8.3 skeleton 6.32.0 Qt 6.12.1 platform Wayland on Laptop HP Pavilion 15-cw1=
000nw 6VL43EA</p><p>MozillaFirefox-161.0-1.1.x86_64</p><p>Linux 7.3.7-1-def=
ault #1 SMP PREEMPT_DYNAMIC</p><p>AMD -- AMD Radeon Vega 6 Graphics (radeon=
si, raven, ACO, DRM 3.64, 7.3.7-1-default)</p><p>OpenGL 4.6 (Core Profile) =
Mesa 26.2.8</p><p>[AMD/ATI] Picasso/Raven 2 [Radeon Vega Series / Radeon Ve=
ga Mobile Series] [1002:15d8] (rev c3)</p><p><br></p><p>greetings,</p><p>Zb=
igniew Luszpinski</p><p><br></p></div></div></div>
      </blockquote>
    </div>
  
--2LKXLDFXAQUAONQNRDIYAnhgwp--
