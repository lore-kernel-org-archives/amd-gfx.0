Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 425E5606A322
	for <amd-gfx@archiver.kernel.org>; Sat,  5 Dec 2026 14:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=aalvCzgr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CCB7E10ECA0;
	Sat,  5 Dec 2026 14:58:06 +0000 (UTC)
X-Greylist: delayed 398 seconds by postgrey-1.36 at gabe;
 Sat, 05 Dec 2026 14:58:00 UTC
Received: from mx4.wp.pl (mx4.wp.pl [212.77.101.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A505710ED0B
 for <amd-gfx@lists.freedesktop.org>; Sat,  5 Dec 2026 14:58:00 +0000 (UTC)
Received: (wp-smtpd smtp.wp.pl 37293 invoked from network);
 5 Dec 2026 15:51:19 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
 t=1796482279; bh=Fwm9NSKvNusG5PiugoaywHYmWceGfshQnD+CMvH+XBM=;
 h=Subject:From:To;
 b=aalvCzgr6wAw07Vau+CFbODUyjC5QN+l4hJtZA5kbKfnbfPnCowvYW07a3CpGzw4y
 X7K10PVhwEbkn3JU8l9myCxxk8kkxfcGSdRmuRF47McDUfSC1gKO+43C2n3O0JQX6H
 IcY3Sf7XlG7aPfqgXCUBOAwnNv6QClVdHtkYcUfc4D0csmp0Mr4Oh0lxJxp6yEdo+a
 t2CkqVBVfRMFQ66Jf7g/E8vKzheF5vAH6t44jrQyeRBE2qXSieuTAij1FGidtEYaKD
 1DLR0nNbvnfMd2PrRSueFVkLdFL56aAgpvzOmBY8Rg7cPr6SfCSchRipjTpkJp+WvL
 jV8goO9SL5Q1g==
Received: from localhost (localhost [83.24.11.160])
 (envelope-sender <zbyszekx2026@wp.pl>)
 by smtp.wp.pl (WP-SMTPD) with SMTP
 for <amd-gfx@lists.freedesktop.org>; 5 Dec 2026 15:51:19 +0100
Content-Type: multipart/alternative; boundary="2XGPNTBVWJLLKPYWNDPOTnhgwp"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: GWP-Draft
X-FactoryStamp: H---
Date: Sat, 05 Dec 2026 15:51:16 +0100
X-Draft-Variant: new
X-Draft-Contenttype: text/html
Priority: normal
Subject: =?UTF-8?Q?Radeon_r600_driver_problem=3A_reject_strides_it_can=27t_handle=2E_Old_AMD_=28r600=29_silently_renders_garbage_instead=2C_while_newer_AMD_drivers_reject_them_properly=2E?=
From: =?UTF-8?Q?zbyszekx2026=40wp=2Epl?= <zbyszekx2026@wp.pl>
To: amd-gfx <amd-gfx@lists.freedesktop.org>
Message-ID: <d7810e2ed7d04f58aa51b6979250323b@grupawp.pl>
X-WP-MailID: 0e00b3c37d70807f088ff1fc64a85f06
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 0000010 [8eNk]                               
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

--2XGPNTBVWJLLKPYWNDPOTnhgwp
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

Hello,  Recently Firefox/Thunderbird 161.0 were released. This version 161.=
0 caused graphical gliches, screen garbage and screen flicker when Settings=
 menu icon was clicked. But only on r600 driver. Later radeonsi driver work=
s great in this situation. In bugreport  bugzilla.mozilla.org https://bugzi=
lla.mozilla.org/show_bug.cgi?id=3D2098396  it was found and fixed upstream.=
 But this error happened because it was driver dependent. Here is root caus=
e of this problem:  bugzilla.mozilla.org https://bugzilla.mozilla.org/show_=
bug.cgi?id=3D2088923#c9 Quote:  Unfortunately this is a KDE problem: kwin r=
elies on the driver to reject strides it can&#39;t handle, and old AMD (r60=
0) silently renders garbage instead, while newer AMD drivers reject them pr=
operly. EndQuote  For me it does not look like KDE issue but r600 driver bu=
g. Can you please fix r600 (and maybe older too if needed) to correctly rej=
ect strides it can&#39;t handle like newer AMD drivers do?  I reproduced th=
is issue on: Linux Fedora 45 on Laptop HP ProBook 455 G1 H0W28EA firefox-16=
1.0-1.fc45.x86_64 Linux 7.3.6-300.fc45.x86_64 #1 SMP PREEMPT_DYNAMIC Mesa -=
- AMD ARUBA (DRM 2.51.0 / 7.3.6-300.fc45.x86_64) 0x1002(AMD) 0x9903 (ARUBA)=
 mesa/r600 26.2.7.0 screen 1366x768@60Hz scales:1.000000|1.000000 SDR OpenG=
L 4.6 (Core Profile) Mesa 26.2.7 [AMD/ATI] Trinity [Radeon HD 7640G] [1002:=
9903] AMD ARUBA on Linux Fedora 45 KDE plasma 6.8.3 skeleton 6.32.0 qt 6.11=
.2 kernel 7.3.6-300.fc45.x86_64 platform Wayland   Verifed that this proble=
m does not exist on my: Suse Tumbleweed KDE 6.8.3 skeleton 6.32.0 Qt 6.12.1=
 platform Wayland on Laptop HP Pavilion 15-cw1000nw 6VL43EA MozillaFirefox-=
161.0-1.1.x86_64 Linux 7.3.7-1-default #1 SMP PREEMPT_DYNAMIC AMD -- AMD Ra=
deon Vega 6 Graphics (radeonsi, raven, ACO, DRM 3.64, 7.3.7-1-default) Open=
GL 4.6 (Core Profile) Mesa 26.2.8 [AMD/ATI] Picasso/Raven 2 [Radeon Vega Se=
ries / Radeon Vega Mobile Series] [1002:15d8] (rev c3)  greetings, Zbigniew=
 Luszpinski=0D

--2XGPNTBVWJLLKPYWNDPOTnhgwp
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html; charset=UTF-8

<p>Hello,</p><p><br></p><p>Recently Firefox/Thunderbird 161.0 were released=
. This version 161.0 caused graphical gliches, screen garbage and screen fl=
icker when Settings menu icon was clicked. But only on r600 driver. Later r=
adeonsi driver works great in this situation. In bugreport <a href=3D"https=
://bugzilla.mozilla.org/show_bug.cgi?id=3D2098396" rel=3D"noopener noreferr=
er nofollow" target=3D"_blank">https://bugzilla.mozilla.org/show_bug.cgi?id=
=3D2098396</a> it was found and fixed upstream. But this error happened bec=
ause it was driver dependent. Here is root cause of this problem: <a href=
=3D"https://bugzilla.mozilla.org/show_bug.cgi?id=3D2088923#c9" rel=3D"noope=
ner noreferrer nofollow" target=3D"_blank">https://bugzilla.mozilla.org/sho=
w_bug.cgi?id=3D2088923#c9</a></p><p>Quote: </p><p>Unfortunately this is a K=
DE problem: kwin relies on the driver to reject strides it can't handle, an=
d old AMD (r600) silently renders garbage instead, while newer AMD drivers =
reject them properly.</p><p>EndQuote</p><p><br></p><p>For me it does not lo=
ok like KDE issue but r600 driver bug. Can you please fix r600 (and maybe o=
lder too if needed) to correctly reject strides it can't handle like newer =
AMD drivers do?</p><p><br></p><p>I reproduced this issue on:</p><p>Linux Fe=
dora 45 on Laptop HP ProBook 455 G1 H0W28EA</p><p>firefox-161.0-1.fc45.x86_=
64</p><p>Linux 7.3.6-300.fc45.x86_64 #1 SMP PREEMPT_DYNAMIC</p><p>Mesa -- A=
MD ARUBA (DRM 2.51.0 / 7.3.6-300.fc45.x86_64) 0x1002(AMD) 0x9903 (ARUBA) me=
sa/r600 26.2.7.0 screen 1366x768@60Hz scales:1.000000|1.000000 SDR</p><p>Op=
enGL 4.6 (Core Profile) Mesa 26.2.7</p><p>[AMD/ATI] Trinity [Radeon HD 7640=
G] [1002:9903] AMD ARUBA on Linux Fedora 45 KDE plasma 6.8.3 skeleton 6.32.=
0 qt 6.11.2 kernel 7.3.6-300.fc45.x86_64 platform Wayland </p><p><br></p><p=
>Verifed that this problem does not exist on my:</p><p>Suse Tumbleweed KDE =
6.8.3 skeleton 6.32.0 Qt 6.12.1 platform Wayland on Laptop HP Pavilion 15-c=
w1000nw 6VL43EA</p><p>MozillaFirefox-161.0-1.1.x86_64</p><p>Linux 7.3.7-1-d=
efault #1 SMP PREEMPT_DYNAMIC</p><p>AMD -- AMD Radeon Vega 6 Graphics (rade=
onsi, raven, ACO, DRM 3.64, 7.3.7-1-default)</p><p>OpenGL 4.6 (Core Profile=
) Mesa 26.2.8</p><p>[AMD/ATI] Picasso/Raven 2 [Radeon Vega Series / Radeon =
Vega Mobile Series] [1002:15d8] (rev c3)</p><p><br></p><p>greetings,</p><p>=
Zbigniew Luszpinski</p><p><br></p>
--2XGPNTBVWJLLKPYWNDPOTnhgwp--
