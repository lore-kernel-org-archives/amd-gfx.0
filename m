Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18213606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 23:39:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=fdAOmSxh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 02A8B10E12D;
	Tue, 15 Dec 2026 23:39:45 +0000 (UTC)
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com
 [209.85.215.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3D83F10E12D
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 23:39:38 +0000 (UTC)
Received: by mail-pg1-f174.google.com with SMTP id
 41be03b00d2f7-ce1a6b24b52so698467a12.3
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 15:39:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797377977; cv=none;
 d=google.com; s=arc-20260327;
 b=n4OgG+MLyAJ8pD6LqM1/igTp2NlQsZrpJk3SxMmGAsa9wD3TQIIlC74v8u1OBdXLhN
 XEn0OBqWTciJ6mNLwu7Nnb7DsoJDvHGC101zzxt/2FnzA44pkoShuXWYhMnomD5mJEet
 EsO9GE0IKiWjqk9e8oP9JRLbQ28DlJBTdGYFegL3QfkaEPVhme2RzZ7/sCbEXsgvWIyp
 wLfiq5AJORYPotxhOvkNSkZsXQrTcVSvuw4Ds96EacRVrTz1zUAbP4QRQe33hYDlvmLU
 KfA1kINH0XjJEVeAJvjvwldBisemSmciZk55FJtn7F89z64xNi/JHeM3/kE518Z/ykZM
 5jKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=U5S0uRdJ4bnsRsnLuSubWR1VD+FesDosa/NLlh9yGng=;
 fh=UBoFPHsdsl7IKCViqYG5hPiFg6TkkeSkSWqrpK9mzGs=;
 b=o1T6W+7VGN9DMfvmQSqsqXmGvr1hN3YsC6aMgRvs5mWiD7vhgoic4zTaGRRDdQ08S9
 go70Nuhb6cQIukHsGirobOIVd0ko3dFmIQoonxoPaGn+MCTw1Xpk4v8uj0PvqE+YX5Sv
 ER9WNc5iS4Icwy+E0OUHmTY2NFRkGJFB1UKP6gwrYNAh2bBZ6QUo5xIJxe5rw9bCc0Ug
 hWw7W91XcwlptEs0kVugRQ1eXswjj/Wn5qBTYo/f3JpNz55TmY4FLSpRP/VusDdxGu0f
 k07YxxE9lzzUqvXaWRMv1XzFzyKjvl90R8JYEjb2c9B/qRkpf/vyHuE9cWFewn/DvzPI
 PHsw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tle.id.au; s=google; t=1797377977; x=1797982777; darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=U5S0uRdJ4bnsRsnLuSubWR1VD+FesDosa/NLlh9yGng=;
 b=fdAOmSxhHYAFKmbZ0Myz+vKXfLyocgXafW32l9d21P7tox6OMNOXz7J/gTglXttw0O
 lS+w9jzF6LsQx3JZduQh1S8Xdyn1efxRiVOKmvRDn0ID/NetzZnYKdGzEUqyJd9EtZVK
 mCE74LuVkFPLqIXK5cIi/CY6RFmE9Auq3IVHToBpgex7wF+pi96O36roV/NAhaAeM6tT
 lURkKdhIOs6x0TGYDgnfwbSpugREvAWeKKug1sDUyxkOG3tE23uJ+IdP9iKCLW6KpCbU
 vvTuChQLFxsem6FRKcJoN+5bjtTPL4bspwOI3q42aSprl7SEPqEfpdIZuixIGD3oozit
 NOTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797377977; x=1797982777;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=U5S0uRdJ4bnsRsnLuSubWR1VD+FesDosa/NLlh9yGng=;
 b=dXceybRnlCf7t6BwbVlFaicOEh2eY4ts0s/Z0TX2vrL3KsJLp/8OqWAF6CP23FbhOn
 4r5KVMf93KhWoqBIRmJRH6KGzvfbsKabV6Dc/0zA8tkHNJUGAsEfaEp+GIxLpgTVmmWl
 rgOywaPDLHeQZtPdnm0EJOUK4eamM8nEA540nJMoP+9ElTDROZykYCGKPjNQeUjRLNe8
 ZiVGZiQyURjReKUwTKivkn7iPK6F6mbWRTmQAMhmMCJntrCWSyUjpIr9N96S9qwyJD4+
 6ycxDCQr4ABG45Usa6vP4Hwk6GKy+6DkAjcj16V1LtGSmKqkgobFw4dwzfpJ4ztu2CJh
 oXWA==
X-Gm-Message-State: AB4q+uE93jzj3vmAUyZbW9MnSE5C2+ZNunMJYadCjw+8ZpG8cP458ZwA
 F5FjMXnsSiwiZW9VclsAbR0t1/J5hNt6pUOIuAQxhVfHyiPD0MLmLC5L5Ai+/sp2ZMa0M0Mwyd/
 bD5MYCD6VakxukxV+ImzPN+NDCmCY26wO7u6MUMNwjs6j9WTj58RskJcO86FM
X-Gm-Gg: AZFdTZeiYO1MAkpEXY0yM9SfDF2cNIPoM86hD5T7CeSQ8951BaCdTum5NH8139qY79+
 MqHeqOwMLe6LB3aWLRXfc2CEopEHOIjLl0s3SOZuuic1XNLe+m48WZML7Q6WzDIC3AnjVRJ8wv7
 4beadAX9qo9l2cTamw2leont6nKZ8UvajGfl2cSx9C8sWaPN2x2VYQnvUemZa4jsVoFR2p49au1
 dOBsMzjducqQ4BsUxDocLJ2VIDYR0qZfX7OICHM9jKgkLKUIIlOOkoUdCZXzIH/iyGRllcj4VCd
 VovISyL6Vrxtx+QhJ8c2390FO9lhoI+BlQzuSzZlyribM6jWj91zXX3f2N3giqnsiFyy7Wol3A8
 fiH+8spFNL6k28pVx+HBdKeZmi4cfV8argE5UNvRC16CDvBuvPtRjgdFb3DWfDdGV0g7k2qqMYS
 7f6tiIky6cWQJ7hh80v4Kzc8ohZhEP2ifYNOeJ7aiZC6iQa9Z/Jckegdx8VOlw8v59cwkZfA==
X-Received: by 2002:a05:6a21:a46:b0:41d:a2ac:2773 with SMTP id
 adf61e73a8af0-428310d4efdmr785273637.66.1797377977335; Tue, 15 Dec 2026
 15:39:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215221300.49296-1-8@tle.id.au>
 <sashiko-outbox-271521@kernel.org>
In-Reply-To: <sashiko-outbox-271521@kernel.org>
From: =?UTF-8?B?VHJ1bmcgTMOq?= <8@tle.id.au>
Date: Wed, 16 Dec 2026 10:39:26 +1100
X-Gm-Features: Aa3M54rPr1V8QlomVQ93fXXVO2e4wtl62P2cl5TMJb-tJPvfgWWM7r2ZWf5mfz0
Message-ID: <CAKS5YXSwmzXQpgGu6ptCG-2WLFnSWxOQvRZsyANwgS5baUHx9w@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu: don't unload MP1 at shutdown on PowerNV (OPAL)
To: sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Content-Type: multipart/alternative; boundary="000000000000ddcec10662b4abd6"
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000ddcec10662b4abd6
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Both points are right, thanks.

I will limit the bypass to MP1 versions before 13.0.0 and add the Fixes
tag in v2. I have only been able to test SMU 11 (Navi 23) on this
platform, so leaving SMU 13 and 14 as they are is the safer scope.

On Wed, Dec 16, 2026 at 9:30=E2=80=AFAM <sashiko-bot@kernel.org> wrote:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/amdgpu: amdgpu_pci_shutdown() skips MP1 unload for SMU
>   13/14 on PowerNV
> - [Low] drm/amdgpu: missing Fixes tag for commit a3a09142f43c
> --
>
> commit b6cd9a5881c053695d88897b9aae43d10ff9e9d7
> Author: Trung L=C3=AA <8@tle.id.au>
>
> > drm/amdgpu: don't unload MP1 at shutdown on PowerNV (OPAL)
> >
> > Background, for those who have not met these machines: OpenPOWER system=
s
> > (IBM POWER8 and POWER9 servers, and the Raptor Talos II and Blackbird
> > desktop boards) run Linux on bare metal as the "powernv" platform. Thei=
r
> > firmware is OPAL, not a BIOS or UEFI. Two things about it matter here:
> >
> >  - It does not run a video option ROM. The GPU is posted by amdgpu.
> >  - When the machine is restarted, a card in a PCIe slot is neither powe=
r
> >    cycled nor reset. It reaches the next kernel in the state the previo=
us
> >    one left it in.
> >
> > The result is that on these machines a Radeon card works after a cold
> > boot, but gives no picture after any restart ("reboot"), until power ha=
s
> > been removed. The machine itself boots normally. amdgpu fails to probe:
> > on a Navi 23 (RX 6600 XT), the MODE1 reset it does on init is refused b=
y
> > the SMU.
> >
> >   amdgpu 0000:03:00.0: enabling device (0544 -> 0546)
> >   amdgpu 0000:03:00.0: MODE1 reset
> >   amdgpu 0000:03:00.0: GPU mode1 reset
> >   amdgpu 0000:03:00.0: SMU: valid command, bad prerequisites msg_reg: 2
> resp_reg: fd
> >   amdgpu 0000:03:00.0: GPU psp mode1 reset
> >   amdgpu 0000:03:00.0: psp reg (0x16080) wait timed out, mask: 8000ffff=
,
> read: 70000 exp: 80000000
> >   amdgpu 0000:03:00.0: PSP firmware loading failed
> >   amdgpu 0000:03:00.0: hw_init of IP block <psp> failed -22
> >   amdgpu 0000:03:00.0: Fatal error during GPU init
> >
> > The first line shows that the card was not reset: its PCI command
> > register still has bus mastering enabled (0544). After a cold boot it
> > reads 0140.
> >
> > The cause is in the shutdown path. amdgpu_pci_shutdown() sets mp1_state
> > to PP_MP1_STATE_UNLOAD, so the SMU is sent PrepareMp1ForUnload on every
> > shutdown and restart. That leaves the SMU waiting for the platform to
> > reset the GPU. PC firmware does that on a restart, so the next kernel
> > finds a fresh card. OPAL does not, so the next kernel finds the SMU sti=
ll
> > unloaded, and the SMU refuses the reset.
> >
> > If the driver is unbound before the restart instead, which does not sen=
d
> > PrepareMp1ForUnload, the same reset on the next boot succeeds:
> >
> >   amdgpu 0000:03:00.0: enabling device (0140 -> 0142)
> >   amdgpu 0000:03:00.0: MODE1 reset
> >   amdgpu 0000:03:00.0: GPU mode1 reset
> >   amdgpu 0000:03:00.0: GPU smu mode1 reset
> >   amdgpu 0000:03:00.0: GPU posting now...
> >   amdgpu 0000:03:00.0: SMU is initialized successfully!
> >
> > The unload is already skipped for a GPU that is passed through to a
> > virtual machine, where restarting the guest does not reset the GPU
> > either. A restart under OPAL is the same situation on bare metal, so sk=
ip
> > the unload there as well.
> >
> > Resetting the slot afterwards is not an alternative. With the GPU in th=
e
> > failed state, an EEH recovery of its slot completes, but the reset on
> > init then fails with the SMU not responding at all.
> >
> > Tested on a Raptor Blackbird (POWER9, OPAL) with a PowerColor RX 6600 X=
T,
> > on 7.3.8: with this change, the GPU probes after a plain reboot, with t=
he
> > command register still reading 0544.
> >
> > Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/5056
> > Signed-off-by: Trung L=C3=AA <8@tle.id.au>
>
> [Severity: Low]
> This fixes a warm-reboot probe failure introduced when PP_MP1_STATE_UNLOA=
D
> was added to amdgpu_pci_shutdown().  Should this include:
>
>   Fixes: a3a09142f43c ("drm/amdgpu: put the SMC into the proper state on
> reset/unload")
>
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> > index 9c14008720063..154bca583ca61 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
>
> [ ... ]
>
> > @@ -2613,7 +2632,7 @@ amdgpu_pci_shutdown(struct pci_dev *pdev)
> >        * unfortunately we can't detect certain
> >        * hypervisors so just do this all the time.
> >        */
> > -     if (!amdgpu_passthrough(adev))
> > +     if (!amdgpu_passthrough(adev) &&
> !amdgpu_no_platform_reset_on_restart())
> >               adev->mp1_state =3D PP_MP1_STATE_UNLOAD;
> >       amdgpu_device_prepare(dev);
> >       amdgpu_device_suspend(dev, true);
>
> [Severity: Medium]
> Should this skip PP_MP1_STATE_UNLOAD on discrete SMU 13/14 GPUs?
>
> On MP1 13.0.0, 13.0.7, 13.0.10, 14.0.2, and 14.0.3, smu_disable_dpms()
> returns early without disabling DPM features, relying on
> PrepareMp1ForUnload.
> Skipping it leaves those cards in a high-voltage, high-temperature state =
on
> warm reboot (for example, in Petitboot or a kernel without amdgpu).
>
> Unlike SMU 11, those ASICs can recover from PrepareMp1ForUnload without a
> platform reset because their init-time MODE1 reset uses the debug mailbox
> (DEBUGSMC_MSG_Mode1Reset), added in 29b1b0b06def ("drm/amd/pm: use debug
> port for mode1 reset request on smu 13&14").
>
> For the same reason, smu_reset_mp1_state() already sends
> PP_MP1_STATE_UNLOAD
> on driver unload for discrete MP1 >=3D 13.0.0 since d76c66c6ad83
> ("drm/amd/pm:
> send unload command to smu during modprobe -r amdgpu").  Restricting this
> bypass to MP1 < 13.0.0 would avoid regressing SMU 13/14 on warm reboot.
>
> --
> Sashiko AI review =C2=B7
> https://sashiko.dev/#/patchset/20261215221300.49296-1-8@tle.id.au?part=3D=
1
>

--000000000000ddcec10662b4abd6
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Both points are right, thanks.<br><br>I will limit the byp=
ass to MP1 versions before 13.0.0 and add the Fixes<br>tag in v2. I have on=
ly been able to test SMU 11 (Navi 23) on this<br>platform, so leaving SMU 1=
3 and 14 as they are is the safer scope.<br></div><br><div class=3D"gmail_q=
uote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Wed, D=
ec 16, 2026 at 9:30=E2=80=AFAM &lt;<a href=3D"mailto:sashiko-bot@kernel.org=
">sashiko-bot@kernel.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail=
_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;border-left=
-style:solid;border-left-color:rgb(204,204,204);padding-left:1ex">Thank you=
 for your contribution! Sashiko AI review found 2 potential<br>
issues to consider:<br>
- [Medium] drm/amdgpu: amdgpu_pci_shutdown() skips MP1 unload for SMU<br>
=C2=A0 13/14 on PowerNV<br>
- [Low] drm/amdgpu: missing Fixes tag for commit a3a09142f43c<br>
--<br>
<br>
commit b6cd9a5881c053695d88897b9aae43d10ff9e9d7<br>
Author: Trung L=C3=AA &lt;<a href=3D"mailto:8@tle.id.au" target=3D"_blank">=
8@tle.id.au</a>&gt;<br>
<br>
&gt; drm/amdgpu: don&#39;t unload MP1 at shutdown on PowerNV (OPAL)<br>
&gt;<br>
&gt; Background, for those who have not met these machines: OpenPOWER syste=
ms<br>
&gt; (IBM POWER8 and POWER9 servers, and the Raptor Talos II and Blackbird<=
br>
&gt; desktop boards) run Linux on bare metal as the &quot;powernv&quot; pla=
tform. Their<br>
&gt; firmware is OPAL, not a BIOS or UEFI. Two things about it matter here:=
<br>
&gt;<br>
&gt;=C2=A0 - It does not run a video option ROM. The GPU is posted by amdgp=
u.<br>
&gt;=C2=A0 - When the machine is restarted, a card in a PCIe slot is neithe=
r power<br>
&gt;=C2=A0 =C2=A0 cycled nor reset. It reaches the next kernel in the state=
 the previous<br>
&gt;=C2=A0 =C2=A0 one left it in.<br>
&gt;<br>
&gt; The result is that on these machines a Radeon card works after a cold<=
br>
&gt; boot, but gives no picture after any restart (&quot;reboot&quot;), unt=
il power has<br>
&gt; been removed. The machine itself boots normally. amdgpu fails to probe=
:<br>
&gt; on a Navi 23 (RX 6600 XT), the MODE1 reset it does on init is refused =
by<br>
&gt; the SMU.<br>
&gt;<br>
&gt;=C2=A0 =C2=A0amdgpu 0000:03:00.0: enabling device (0544 -&gt; 0546)<br>
&gt;=C2=A0 =C2=A0amdgpu 0000:03:00.0: MODE1 reset<br>
&gt;=C2=A0 =C2=A0amdgpu 0000:03:00.0: GPU mode1 reset<br>
&gt;=C2=A0 =C2=A0amdgpu 0000:03:00.0: SMU: valid command, bad prerequisites=
 msg_reg: 2 resp_reg: fd<br>
&gt;=C2=A0 =C2=A0amdgpu 0000:03:00.0: GPU psp mode1 reset<br>
&gt;=C2=A0 =C2=A0amdgpu 0000:03:00.0: psp reg (0x16080) wait timed out, mas=
k: 8000ffff, read: 70000 exp: 80000000<br>
&gt;=C2=A0 =C2=A0amdgpu 0000:03:00.0: PSP firmware loading failed<br>
&gt;=C2=A0 =C2=A0amdgpu 0000:03:00.0: hw_init of IP block &lt;psp&gt; faile=
d -22<br>
&gt;=C2=A0 =C2=A0amdgpu 0000:03:00.0: Fatal error during GPU init<br>
&gt;<br>
&gt; The first line shows that the card was not reset: its PCI command<br>
&gt; register still has bus mastering enabled (0544). After a cold boot it<=
br>
&gt; reads 0140.<br>
&gt;<br>
&gt; The cause is in the shutdown path. amdgpu_pci_shutdown() sets mp1_stat=
e<br>
&gt; to PP_MP1_STATE_UNLOAD, so the SMU is sent PrepareMp1ForUnload on ever=
y<br>
&gt; shutdown and restart. That leaves the SMU waiting for the platform to<=
br>
&gt; reset the GPU. PC firmware does that on a restart, so the next kernel<=
br>
&gt; finds a fresh card. OPAL does not, so the next kernel finds the SMU st=
ill<br>
&gt; unloaded, and the SMU refuses the reset.<br>
&gt;<br>
&gt; If the driver is unbound before the restart instead, which does not se=
nd<br>
&gt; PrepareMp1ForUnload, the same reset on the next boot succeeds:<br>
&gt;<br>
&gt;=C2=A0 =C2=A0amdgpu 0000:03:00.0: enabling device (0140 -&gt; 0142)<br>
&gt;=C2=A0 =C2=A0amdgpu 0000:03:00.0: MODE1 reset<br>
&gt;=C2=A0 =C2=A0amdgpu 0000:03:00.0: GPU mode1 reset<br>
&gt;=C2=A0 =C2=A0amdgpu 0000:03:00.0: GPU smu mode1 reset<br>
&gt;=C2=A0 =C2=A0amdgpu 0000:03:00.0: GPU posting now...<br>
&gt;=C2=A0 =C2=A0amdgpu 0000:03:00.0: SMU is initialized successfully!<br>
&gt;<br>
&gt; The unload is already skipped for a GPU that is passed through to a<br=
>
&gt; virtual machine, where restarting the guest does not reset the GPU<br>
&gt; either. A restart under OPAL is the same situation on bare metal, so s=
kip<br>
&gt; the unload there as well.<br>
&gt;<br>
&gt; Resetting the slot afterwards is not an alternative. With the GPU in t=
he<br>
&gt; failed state, an EEH recovery of its slot completes, but the reset on<=
br>
&gt; init then fails with the SMU not responding at all.<br>
&gt;<br>
&gt; Tested on a Raptor Blackbird (POWER9, OPAL) with a PowerColor RX 6600 =
XT,<br>
&gt; on 7.3.8: with this change, the GPU probes after a plain reboot, with =
the<br>
&gt; command register still reading 0544.<br>
&gt;<br>
&gt; Closes: <a href=3D"https://gitlab.freedesktop.org/drm/amd/-/issues/505=
6" rel=3D"noreferrer" target=3D"_blank">https://gitlab.freedesktop.org/drm/=
amd/-/issues/5056</a><br>
&gt; Signed-off-by: Trung L=C3=AA &lt;<a href=3D"mailto:8@tle.id.au" target=
=3D"_blank">8@tle.id.au</a>&gt;<br>
<br>
[Severity: Low]<br>
This fixes a warm-reboot probe failure introduced when PP_MP1_STATE_UNLOAD<=
br>
was added to amdgpu_pci_shutdown().=C2=A0 Should this include:<br>
<br>
=C2=A0 Fixes: a3a09142f43c (&quot;drm/amdgpu: put the SMC into the proper s=
tate on reset/unload&quot;)<br>
<br>
&gt; diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_drv.c<br>
&gt; index 9c14008720063..154bca583ca61 100644<br>
&gt; --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c<br>
&gt; +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c<br>
<br>
[ ... ]<br>
<br>
&gt; @@ -2613,7 +2632,7 @@ amdgpu_pci_shutdown(struct pci_dev *pdev)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 * unfortunately we can&#39;t detect certain=
<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 * hypervisors so just do this all the time.=
<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 */<br>
&gt; -=C2=A0 =C2=A0 =C2=A0if (!amdgpu_passthrough(adev))<br>
&gt; +=C2=A0 =C2=A0 =C2=A0if (!amdgpu_passthrough(adev) &amp;&amp; !amdgpu_=
no_platform_reset_on_restart())<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0adev-&gt;mp1_sta=
te =3D PP_MP1_STATE_UNLOAD;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0amdgpu_device_prepare(dev);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0amdgpu_device_suspend(dev, true);<br>
<br>
[Severity: Medium]<br>
Should this skip PP_MP1_STATE_UNLOAD on discrete SMU 13/14 GPUs?<br>
<br>
On MP1 13.0.0, 13.0.7, 13.0.10, 14.0.2, and 14.0.3, smu_disable_dpms()<br>
returns early without disabling DPM features, relying on PrepareMp1ForUnloa=
d.<br>
Skipping it leaves those cards in a high-voltage, high-temperature state on=
<br>
warm reboot (for example, in Petitboot or a kernel without amdgpu).<br>
<br>
Unlike SMU 11, those ASICs can recover from PrepareMp1ForUnload without a<b=
r>
platform reset because their init-time MODE1 reset uses the debug mailbox<b=
r>
(DEBUGSMC_MSG_Mode1Reset), added in 29b1b0b06def (&quot;drm/amd/pm: use deb=
ug<br>
port for mode1 reset request on smu 13&amp;14&quot;).<br>
<br>
For the same reason, smu_reset_mp1_state() already sends PP_MP1_STATE_UNLOA=
D<br>
on driver unload for discrete MP1 &gt;=3D 13.0.0 since d76c66c6ad83 (&quot;=
drm/amd/pm:<br>
send unload command to smu during modprobe -r amdgpu&quot;).=C2=A0 Restrict=
ing this<br>
bypass to MP1 &lt; 13.0.0 would avoid regressing SMU 13/14 on warm reboot.<=
br>
<br>
-- <br>
Sashiko AI review =C2=B7 <a href=3D"https://sashiko.dev/#/patchset/20261215=
221300.49296-1-8@tle.id.au?part=3D1" rel=3D"noreferrer" target=3D"_blank">h=
ttps://sashiko.dev/#/patchset/20261215221300.49296-1-8@tle.id.au?part=3D1</=
a><br>
</blockquote></div>

--000000000000ddcec10662b4abd6--
