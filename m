Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 351DC606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 00:01:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=R3KtPWUG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 647C61123C4;
	Wed, 16 Dec 2026 00:01:43 +0000 (UTC)
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com
 [209.85.216.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 375431123CC
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 00:01:37 +0000 (UTC)
Received: by mail-pj1-f44.google.com with SMTP id
 98e67ed59e1d1-3b413997581so763601a91.2
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 16:01:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797379297; cv=none;
 d=google.com; s=arc-20260327;
 b=sokRFCsKuBJdzXTWIsKiTP3J/UqYSD0frOWByz/uXROSXtH5F8YvHnSjTdepZYT8RV
 aIbqtvObeAqwRQDzusA8OaZoOEeFb2fU39RWUG04+09gCRzuW6C530rzG7ilICVfH2lm
 abhaE4Uud5Xbe01YXG3150t24gq3w8LGmvsQ3YkZlbUrvqwxa4/08p/PE5uVb3RCKwBa
 7TduOsyqz6hk7y9kmaZuRDxQQVZYTxOtS8+VzKDgbsy7dAPVrPn1MsXidbiAX4/Lgsq8
 QFCHgV5PItML2iVbezvJBL0jdMzSLlsDfAo/1yH8rcAvtajn+XnEIPC5vZRYuWR3mn6l
 Nfgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=98v5+oDInxkR5S6id0VwLg9oz96j9UbtsKCBepGTv5c=;
 fh=UBoFPHsdsl7IKCViqYG5hPiFg6TkkeSkSWqrpK9mzGs=;
 b=EJZSwK5fOt8DfJwoP9e3jQdNYUBl36rPJgRTlhKo19Di/uC579K0EF9HoVqTxm1WiI
 nhq1Onb+QdZwdHXros6QDbVhwwIjcIs9zenPvn0ErOeWYgGd8+jQtSbklLDy+qVjp34n
 JPvw8xxvXVvHGqAh+HbdQqNg+nhAA116JayM7UfpDmdZ2xM95sARGT0bCvez8s1sWrJg
 EfFC16Ca9kWaV/f8tDqUgWf79jqa/7LHa/z/z99ZwMK0MoyH+hPp8jtqmQoBL2XINzxr
 V1g/oam15XaDcx0dolcL3Uy3g4qBaTDU98PGz60f5nSd2xbYNUf4deXSdqS6dc3ltbeM
 7NkA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tle.id.au; s=google; t=1797379297; x=1797984097; darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=98v5+oDInxkR5S6id0VwLg9oz96j9UbtsKCBepGTv5c=;
 b=R3KtPWUGB4cO+dppAxCHFHZhEirj7vJHL07ynf9H5ph31ObPxWP5Xrnc5t1oh0LfJU
 8dZUOl7jAy6YeffwR6Lk5fZbFq1cB1MsHPWu322GnUpzT+BlrOIbmZ9Ncm/G+aSetm8i
 RLmyIb45F2x3BDYaTR0YqccB+PLKVpxtOczynm9dGpP+ZfoAutPDU7h6tSGyECNPTv7q
 tELRrngoeNdR4d3MVufdOrJ8mtp3VyNDM5Y/r5GuFowCR7+7QlhezpzByuafVTMFMKKN
 mT56Lo+4CfWoLZh0/bMJt6BvEQW7X1tboJgBGIQpIwcq8G/AcKgipDoX0lyXCtPJRHwa
 5EtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797379297; x=1797984097;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=98v5+oDInxkR5S6id0VwLg9oz96j9UbtsKCBepGTv5c=;
 b=cLbCPKLWC30rgZOZBNGZXgY1tE2r75i+GpEnwXM+Nyc+N0kV9ZOGGRG4+/vVtEWc6j
 6+UQnATHl8tM3y7jNDCilZfcTsC5SsvwSQhDghFKQpKsK07s1/p5DDG4TECHqbxfB5GY
 EHxOv3eUqTXHfzw9e0YSRD7EeO2nQgfyxMOeKN8p+EtZ+y7z4+PYutYgPQSwJKTCx3mQ
 2kMN4g9dM5ozDpSfvTPY30ZjmvzTMEb6Wl3BpTE9R+VOtZP7ITn6gHInHqPLfX07r9D1
 +iejqDZv24HwjzPHndPfnKb6VkFMV3kv2MqRWcFA3ILKuvM+0ksjKEoZ52IereTkA3Bo
 DX+g==
X-Gm-Message-State: AB4q+uHTD/KOS3/1pdgjiTLgQKnwut9lVKvOITTXCY/buljpPWv35a5T
 VH/1n1kir0Y9xybg/mV2zqS7Kwcybf3WbftLcYro4+UWvxBdkN1UZ90Nj4wfC/IObse1usaZOcV
 MAI/9xV2dBIUSYFllxyIFsEoW9AYuEsDO3UeYW9QPRQ==
X-Gm-Gg: AZFdTZeizdvPtXm7B6VqNpKOiQYKF/hc4JliLA1NLfbg3OztZg2anmyDLm1BWrkWIrh
 n7mNNQE0XTsQCeDbx7yBV6XBqD4n5ten4HW1eSFQtQJhb4YWKmbQlNWF3z/dkhU41UreWdyt0Q3
 vRt/dgGNYebVxEmI6o4qeR07ato0bzFXE2dW7fos57h/FYFXg+0e1LJzffAxqg8eQG/2xMhkuXo
 Gyln9EfPrOEEJHb9YnyQZdjOuiN8Lk9pJlZV/lrL8Rw2psC5APd9t20afa8IycoZD/Y5CrUS6Qp
 9bbHAx6/6Lt0mb5I8qkF67BzQAS6tl5fR+9mt4jEsFfPNG5v2EaUWP+4oBMsKTOBcMY9SJEQiBQ
 jsOn66AfFYD9ZHiMCSWqdZLlvEiG6c5HpL7wx1F7ZWqHH12Z/2w5E3imGs5NIdcB9jQYFLHGaSX
 0NnR+YgaMmpC3+zIq42P9oLK4ThtuY+rJXzBE29VvGN9vA0A7F
X-Received: by 2002:a17:90b:3d8f:b0:3b1:bee2:223d with SMTP id
 98e67ed59e1d1-3b9461b920fmr821425a91.53.1797379296478; Tue, 15 Dec 2026
 16:01:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215233933.51378-1-8@tle.id.au>
 <sashiko-outbox-271636@kernel.org>
In-Reply-To: <sashiko-outbox-271636@kernel.org>
From: =?UTF-8?B?VHJ1bmcgTMOq?= <8@tle.id.au>
Date: Wed, 16 Dec 2026 11:01:25 +1100
X-Gm-Features: Aa3M54r_0VhRlIxK-Dd7sj1-8pmk6fSszTiqtLJFCvsGDL3UDFceFyFGmAP-Xx0
Message-ID: <CAKS5YXSNdKeP-Wvw88fmioR9gRZshZGKYROJFWak6JXXc4EDxg@mail.gmail.com>
Subject: Re: [PATCH v2] drm/amdgpu: don't unload MP1 at shutdown on PowerNV
 before SMU 13
To: sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Content-Type: multipart/alternative; boundary="0000000000007e56e00662b4fa6c"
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000007e56e00662b4fa6c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Agreed. Aldebaran resets over the normal mailbox and does not return
early in smu_disable_dpms(), so it belongs with SMU 11 here. I will
exclude only the five MP1 versions in the next version and update the
comment and commit message.

On Wed, Dec 16, 2026 at 10:48=E2=80=AFAM <sashiko-bot@kernel.org> wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/amdgpu: MP1 < 13.0.0 cutoff excludes Aldebaran (13.0.2)
>   on OPAL shutdown
> --
>
> commit 1e40aa0a451c27f69b20c7885fe8ca7a35f9b03f
> Author: Trung L=C3=AA <8@tle.id.au>
>
> drm/amdgpu: don't unload MP1 at shutdown on PowerNV before SMU 13
>
> This commit skips setting PP_MP1_STATE_UNLOAD in amdgpu_pci_shutdown() on
> PowerNV/OPAL systems for GPUs with MP1 IP version below 13.0.0 so the SMU
> does not refuse a MODE1 reset after a warm reboot without a PCIe reset.
>
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> > index 9c14008720063..197fa65f8b0c2 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
>
> [ ... ]
>
> > @@ -2595,6 +2599,25 @@ amdgpu_pci_remove(struct pci_dev *pdev)
> >       pci_wait_for_pending_transaction(pdev);
> >  }
> >
> > +/*
> > + * PrepareMp1ForUnload leaves the SMU waiting for the platform to rese=
t
> the
> > + * GPU. Where the firmware does not reset PCI devices when the machine
> is
> > + * restarted, the SMU is still in that state when the next kernel
> probes the
> > + * GPU, and before SMU 13 it then refuses the reset that the driver
> needs.
> > + *
> > + * SMU 13 and later are left alone: they rely on the unload to disable
> their
> > + * DPM features, and they request the reset through the debug mailbox.
> > + */
> > +static bool amdgpu_skip_mp1_unload_on_shutdown(struct amdgpu_device
> *adev)
> > +{
> > +#ifdef CONFIG_PPC_POWERNV
> > +     return firmware_has_feature(FW_FEATURE_OPAL) &&
> > +            amdgpu_ip_version(adev, MP1_HWIP, 0) < IP_VERSION(13, 0, 0=
);
> > +#else
> > +     return false;
> > +#endif
> > +}
>
> [Severity: Medium]
> Does the < IP_VERSION(13, 0, 0) cutoff miss Aldebaran (MP1 13.0.2)?
>
> smu_disable_dpms() returns early only for MP1 13.0.0, 13.0.7, 13.0.10,
> 14.0.2, and 14.0.3, and only those five use the debug mailbox for MODE1
> reset.
>
> Aldebaran (MP1 13.0.2) does not return early in smu_disable_dpms(), sends
> MODE1 reset over the normal SMC mailbox in aldebaran_mode1_reset(), and
> still sends PrepareMp1ForUnload in aldebaran_set_mp1_state().
>
> On a PowerNV/OPAL warm reboot without a PCIe reset, Aldebaran will still
> unload MP1 at shutdown without a debug-mailbox reset path on the next boo=
t.
> Should this check exclude only those five MP1 versions and update the
> comment and commit message accordingly?
>
> --
> Sashiko AI review =C2=B7
> https://sashiko.dev/#/patchset/20261215233933.51378-1-8@tle.id.au?part=3D=
1
>

--0000000000007e56e00662b4fa6c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Agreed. Aldebaran resets over the normal mailbox and does =
not return<br>early in smu_disable_dpms(), so it belongs with SMU 11 here. =
I will<br>exclude only the five MP1 versions in the next version and update=
 the<br>comment and commit message.<br></div><br><div class=3D"gmail_quote =
gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Wed, Dec 16=
, 2026 at 10:48=E2=80=AFAM &lt;<a href=3D"mailto:sashiko-bot@kernel.org">sa=
shiko-bot@kernel.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quo=
te" style=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;border-left-sty=
le:solid;border-left-color:rgb(204,204,204);padding-left:1ex">Thank you for=
 your contribution! Sashiko AI review found 1 potential<br>
issue to consider:<br>
- [Medium] drm/amdgpu: MP1 &lt; 13.0.0 cutoff excludes Aldebaran (13.0.2)<b=
r>
=C2=A0 on OPAL shutdown<br>
--<br>
<br>
commit 1e40aa0a451c27f69b20c7885fe8ca7a35f9b03f<br>
Author: Trung L=C3=AA &lt;<a href=3D"mailto:8@tle.id.au" target=3D"_blank">=
8@tle.id.au</a>&gt;<br>
<br>
drm/amdgpu: don&#39;t unload MP1 at shutdown on PowerNV before SMU 13<br>
<br>
This commit skips setting PP_MP1_STATE_UNLOAD in amdgpu_pci_shutdown() on<b=
r>
PowerNV/OPAL systems for GPUs with MP1 IP version below 13.0.0 so the SMU<b=
r>
does not refuse a MODE1 reset after a warm reboot without a PCIe reset.<br>
<br>
&gt; diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_drv.c<br>
&gt; index 9c14008720063..197fa65f8b0c2 100644<br>
&gt; --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c<br>
&gt; +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c<br>
<br>
[ ... ]<br>
<br>
&gt; @@ -2595,6 +2599,25 @@ amdgpu_pci_remove(struct pci_dev *pdev)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0pci_wait_for_pending_transaction(pdev);<br>
&gt;=C2=A0 }<br>
&gt;=C2=A0 <br>
&gt; +/*<br>
&gt; + * PrepareMp1ForUnload leaves the SMU waiting for the platform to res=
et the<br>
&gt; + * GPU. Where the firmware does not reset PCI devices when the machin=
e is<br>
&gt; + * restarted, the SMU is still in that state when the next kernel pro=
bes the<br>
&gt; + * GPU, and before SMU 13 it then refuses the reset that the driver n=
eeds.<br>
&gt; + *<br>
&gt; + * SMU 13 and later are left alone: they rely on the unload to disabl=
e their<br>
&gt; + * DPM features, and they request the reset through the debug mailbox=
.<br>
&gt; + */<br>
&gt; +static bool amdgpu_skip_mp1_unload_on_shutdown(struct amdgpu_device *=
adev)<br>
&gt; +{<br>
&gt; +#ifdef CONFIG_PPC_POWERNV<br>
&gt; +=C2=A0 =C2=A0 =C2=A0return firmware_has_feature(FW_FEATURE_OPAL) &amp=
;&amp;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 amdgpu_ip_version(adev, MP1=
_HWIP, 0) &lt; IP_VERSION(13, 0, 0);<br>
&gt; +#else<br>
&gt; +=C2=A0 =C2=A0 =C2=A0return false;<br>
&gt; +#endif<br>
&gt; +}<br>
<br>
[Severity: Medium]<br>
Does the &lt; IP_VERSION(13, 0, 0) cutoff miss Aldebaran (MP1 13.0.2)?<br>
<br>
smu_disable_dpms() returns early only for MP1 13.0.0, 13.0.7, 13.0.10,<br>
14.0.2, and 14.0.3, and only those five use the debug mailbox for MODE1<br>
reset.<br>
<br>
Aldebaran (MP1 13.0.2) does not return early in smu_disable_dpms(), sends<b=
r>
MODE1 reset over the normal SMC mailbox in aldebaran_mode1_reset(), and<br>
still sends PrepareMp1ForUnload in aldebaran_set_mp1_state().<br>
<br>
On a PowerNV/OPAL warm reboot without a PCIe reset, Aldebaran will still<br=
>
unload MP1 at shutdown without a debug-mailbox reset path on the next boot.=
<br>
Should this check exclude only those five MP1 versions and update the<br>
comment and commit message accordingly?<br>
<br>
-- <br>
Sashiko AI review =C2=B7 <a href=3D"https://sashiko.dev/#/patchset/20261215=
233933.51378-1-8@tle.id.au?part=3D1" rel=3D"noreferrer" target=3D"_blank">h=
ttps://sashiko.dev/#/patchset/20261215233933.51378-1-8@tle.id.au?part=3D1</=
a><br>
</blockquote></div>

--0000000000007e56e00662b4fa6c--
