Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA1F3606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 25 Dec 2026 09:34:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OcCFbnsl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 39EEF10F29F;
	Fri, 25 Dec 2026 09:34:05 +0000 (UTC)
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com
 [209.85.215.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A46F10E112
 for <amd-gfx@lists.freedesktop.org>; Thu, 24 Dec 2026 07:22:36 +0000 (UTC)
Received: by mail-pg1-f169.google.com with SMTP id
 41be03b00d2f7-ce14e1622d4so1099219a12.1
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 23:22:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798096956; cv=none;
 d=google.com; s=arc-20260327;
 b=P1PIA3uzIpQ1IEBQBkRAug4Ml5oB6/4A7nc71HThu7Vrh5bauBnrPyg0veaLP5a8Up
 tiOLtDkB41F07Dr9/6FSkWc25Ek3nkPC9zQnW0W8LRfTcRSal+XWjD74aNtagFOjVlCw
 1HLSZK2c0ZANkUjLnOPaBbCsFGJVerzAKCdAiDNhIGj1yTpp8pe88tT1tOv9l0VT766T
 JctODgdJ+StuijewgXpFTHnyer+1xRmuQb2rxgb9EQyy6U1bdM9LB1M50zDlQtJzbxhE
 tq+XmmYJYqB963y0M04wL+09uU4HifS0VWNhxp046MoqgYjZxKphFpvPxGteCRnP1g08
 o0ZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=Ph2z+PFbHPMZYS9LFWaAhGI9yKdyRowo8V3j6d50pCY=;
 fh=y9RJl4sK9nNx0skIgRwn8znJPpTky7eUolgrBrGHaM4=;
 b=ZXFJHA49L5jSeRkVsOAH1W2OrdUpD59l3QYTTlW5r7IYlJ/cFSC9afGkhkrS8vtCv2
 fwGzqPj09re/+wpp9W6cUkbOQYoEfPVyvAuVhJFQK1AHgIxK2K85BKDYO0A2RigfBhSZ
 zO24pbwqen4sy+zgO2O+nEjy4HfaKjsneJ8FAsQ7tTIX9iDyh8cDONfRNnDjVCBIc+qg
 c8QRRfS8xbuCa5ANzaFAsKYGI/+tcESMQ80DTeFVw+xBg/rNhHbWhuwbdkbCnh86+2PL
 YxhZxiSFUFYZAqAUl7pCl+Vx9WUwJyy4jPI1uAFWBdAXNo9FqQGTG2eyJ0fqlCFe81sx
 NIOQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798096956; x=1798701756; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ph2z+PFbHPMZYS9LFWaAhGI9yKdyRowo8V3j6d50pCY=;
 b=OcCFbnslYs92TEl0+c91t7rN1t1MvGZdp9onfvknsIgwTB8rKHnkKSQiJf4RDIXhAC
 DKGtzqzhGfQIOuilhs1ftnnsuR0Zk66lirrErhcWGUOr7LpZkdrIl+DJUz0iuaY0gH1t
 mrBV7OnDSCGdd82TklQXRbf8v/ohHdn27DIkoAwoq7z7J4VdX2FvNjzyD5YJDz/ihgnh
 2IHYHwp3DEFi2rj/PmtlqPt2YN0dX4GcwEkyKh5V+gK2XpSrOOfRqSrt5bcp2OHmu/nT
 jzV84BTO+pUXvW2GkLxwp7sl06NsJbqqpbrrs3UJ403qgrtOGaa2E0xDvdmllL8UGWTK
 UN1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798096956; x=1798701756;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Ph2z+PFbHPMZYS9LFWaAhGI9yKdyRowo8V3j6d50pCY=;
 b=FQNb1s0rEh5XP2cniA64dK94Ub8XrIRMwtmiAt9f+/8OIMtPNu9HYMS6wYIZ9ZH61K
 48TDP4qqlSeTzSQEA+PF2rMsfvH3tL026DozfXe9AOC69b/MK374MA3tpK7ndf1rg/Vc
 Gnxpx3b9krtVAKjGq/QwlZdUr0QDfLXSeshmzj5HTn1s5TEF9FiMAP8itacu4P/CmlMJ
 UWBKZ+DkixYOxLm3peDlku9f/D37tgx0h7Rm2wLpQmRgEVuOZl/uKsXV2cnmsDs2y0Z/
 gkb8QfL/Scy4QIJu+8/wjbq2kzf7Y+VWeIlRqKrUBwuDtvUkmSu7LDZ1finpZ0paooso
 mhCw==
X-Forwarded-Encrypted: i=1;
 AL+hErG57jmMWjnZ7xZBKSLc/XbnlNP8A4Rg0ukEvPkLWOB8B1Bzu0n109j4bLwQ1uCZPGhenTJDWEB2@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHGKlNPAu/neqjuS8xluTzW1dxKDoJTs82KL6TdhcoNxTZTDYzW
 EUJp6clTJ2TGtWw9YQurCdhSepGoI6GSDxuPLKxIcjilv0SQvKN0vnN9OFF2so+1K2zox3jcuM8
 iBDJfzA5r7R1atHbOkQfZ/UaBCanU1ds=
X-Gm-Gg: AZFdTZe9m6X3VOguHUlDMbqb/jO0+eukExceho5DKBLJD0JyW2SlerAD7XyQDm+g26C
 ZUFGldqLwGjd9/OqHSE/LCH6C3tV865RXu9t4kIB9m+zPCenQu8RCBFRpbLScfLcCfiLFMpVrlj
 nxHGGk94Jl2oR0zvvxdWYKyymPytOE27tylAUuvrRDjoUDW404hR6gC3vlyyf5cobAoM7/CEij5
 C9DqL5jaVrblJXM6q0XQkZvHMiK9n0AwDIu1j6eMthQDXs5e3f0LBCtErm69c7rUR9tHxBQbx/d
 AtuAnmeFR5Ml9hfgXtwXUD1KVrsu+IU+mUBr493k7I13h2e3B9fGoLH4JKNphJ8VfAH/IcPBrrv
 ORitpcGkz+3/1gEu42/Qyxh35njFi7M0MZo0cvWakLtZ14X7TIK7qxdKmxEj602dVZvqrd4FihS
 uLThgRLIoBhN7tTWrb
X-Received: by 2002:a17:90b:4cc4:b0:3bb:7615:16ad with SMTP id
 98e67ed59e1d1-3bbbb7c3c37mr6993501a91.38.1798096955424; Wed, 23 Dec 2026
 23:22:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: kittener White <xkittener@gmail.com>
Date: Thu, 24 Dec 2026 15:22:23 +0800
X-Gm-Features: Aa3M54rx16P6Sd98W6ToW1ysxmaZTER5aItp50f4OWArBEOXAWKjkqw8OzlfQbI
Message-ID: <CA+cu=Hnm8vJbUeEW+U1PzYzz4mV4VaWQ2Oen9OEG6=ZJnXVR7A@mail.gmail.com>
Subject: [BUG] drm/amdkfd: resume prefix reaches !peer_pdd warnings in
 map/unmap TLB flush loops
To: Felix Kuehling <Felix.Kuehling@amd.com>, amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Content-Type: multipart/alternative; boundary="0000000000004cc1de06635c1235"
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:34:04 +0000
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

--0000000000004cc1de06635c1235
Content-Type: text/plain; charset="UTF-8"

Reporter: Kaiyu Xie

Affected versions:
- Reproduced on Linux 7.0.14-amd-kcov-kasan, based on mainline Linux 7.0.14.
- Source inspection of Linux v7.4 shows the same WARN_ON_ONCE(!peer_pdd)
post-sync lookups in both functions.
- v7.4 has not yet been runtime-tested with the reproducer.
- Hardware used for the 7.0.14 test: AMD Radeon AI PRO R9700, gfx1201.

Summary:
The map and unmap ioctls use args->n_success as the starting index for
their validation/mapping loops, but their post-sync TLB-flush loops restart
at index zero. With n_success == n_devices, the first loop is skipped while
the second loop processes a user-supplied device ID that was never
validated by the first loop.

An invalid ID in this resume prefix produces WARN_ON_ONCE(!peer_pdd) in
both:
- kfd_ioctl_map_memory_to_gpu()
- kfd_ioctl_unmap_memory_from_gpu()

These are two call sites of the same loop-bound/index-validation issue and
are therefore reported together.

Relevant control flow:
    for (i = args->n_success; i < args->n_devices; i++) {
        peer_pdd = kfd_process_device_data_by_id(p, devices_arr[i]);
        if (!peer_pdd)
            ... return error ...
        ...
    }

    ...

    for (i = 0; i < args->n_devices; i++) {
        peer_pdd = kfd_process_device_data_by_id(p, devices_arr[i]);
        if (WARN_ON_ONCE(!peer_pdd))
            continue;
        ...
    }

Observed traces on 7.0.14:
    WARNING: .../amdkfd/kfd_chardev.c:1361 at
kfd_ioctl_map_memory_to_gpu+0x9aa/0xc70 [amdgpu]

and:

    WARNING: .../amdkfd/kfd_chardev.c:1455 at
kfd_ioctl_unmap_memory_from_gpu+0x87e/0xaa0 [amdgpu]

Expected behavior:
Every device ID consumed by the post-sync loop should have passed the same
validation as IDs consumed by the initial loop, or the resume prefix should
be handled without treating an invalid userspace-supplied state as a kernel
invariant violation.

Actual behavior:
A user-controlled resume state allows an unvalidated ID to reach
WARN_ON_ONCE(!peer_pdd).

Impact:
The demonstrated impact is a kernel warning. Configurations with
panic_on_warn=1 can turn this into a denial of service. No memory
corruption or privilege escalation has been demonstrated.

Suggested fix direction:
Make validation and consumption use consistent index ranges, or explicitly
validate the resume prefix before entering the post-sync loop. Please also
cover both map and unmap with a regression test using n_success ==
n_devices and an invalid ID.

Reproducer:
Small fixed-parameter C reproducers for both call sites are available and
can be shared with maintainers on request. They are not included in this
public posting.

--0000000000004cc1de06635c1235
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Reporter: Kaiyu Xie<br><br>Affected versions:<br>- Reprodu=
ced on Linux 7.0.14-amd-kcov-kasan, based on mainline Linux 7.0.14.<br>- So=
urce inspection of Linux v7.4 shows the same WARN_ON_ONCE(!peer_pdd) post-s=
ync lookups in both functions.<br>- v7.4 has not yet been runtime-tested wi=
th the reproducer.<br>- Hardware used for the 7.0.14 test: AMD Radeon AI PR=
O R9700, gfx1201.<br><br>Summary:<br>The map and unmap ioctls use args-&gt;=
n_success as the starting index for their validation/mapping loops, but the=
ir post-sync TLB-flush loops restart at index zero. With n_success =3D=3D n=
_devices, the first loop is skipped while the second loop processes a user-=
supplied device ID that was never validated by the first loop.<br><br>An in=
valid ID in this resume prefix produces WARN_ON_ONCE(!peer_pdd) in both:<br=
>- kfd_ioctl_map_memory_to_gpu()<br>- kfd_ioctl_unmap_memory_from_gpu()<br>=
<br>These are two call sites of the same loop-bound/index-validation issue =
and are therefore reported together.<br><br>Relevant control flow:<br>=C2=
=A0 =C2=A0 for (i =3D args-&gt;n_success; i &lt; args-&gt;n_devices; i++) {=
<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 peer_pdd =3D kfd_process_device_data_by_id(=
p, devices_arr[i]);<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!peer_pdd)<br>=C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ... return error ...<br>=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 ...<br>=C2=A0 =C2=A0 }<br><br>=C2=A0 =C2=A0 ...<br><br>=C2=A0=
 =C2=A0 for (i =3D 0; i &lt; args-&gt;n_devices; i++) {<br>=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 peer_pdd =3D kfd_process_device_data_by_id(p, devices_arr[i])=
;<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (WARN_ON_ONCE(!peer_pdd))<br>=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 continue;<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 ..=
.<br>=C2=A0 =C2=A0 }<br><br>Observed traces on 7.0.14:<br>=C2=A0 =C2=A0 WAR=
NING: .../amdkfd/kfd_chardev.c:1361 at kfd_ioctl_map_memory_to_gpu+0x9aa/0x=
c70 [amdgpu]<br><br>and:<br><br>=C2=A0 =C2=A0 WARNING: .../amdkfd/kfd_chard=
ev.c:1455 at kfd_ioctl_unmap_memory_from_gpu+0x87e/0xaa0 [amdgpu]<br><br>Ex=
pected behavior:<br>Every device ID consumed by the post-sync loop should h=
ave passed the same validation as IDs consumed by the initial loop, or the =
resume prefix should be handled without treating an invalid userspace-suppl=
ied state as a kernel invariant violation.<br><br>Actual behavior:<br>A use=
r-controlled resume state allows an unvalidated ID to reach WARN_ON_ONCE(!p=
eer_pdd).<br><br>Impact:<br>The demonstrated impact is a kernel warning. Co=
nfigurations with panic_on_warn=3D1 can turn this into a denial of service.=
 No memory corruption or privilege escalation has been demonstrated.<br><br=
>Suggested fix direction:<br>Make validation and consumption use consistent=
 index ranges, or explicitly validate the resume prefix before entering the=
 post-sync loop. Please also cover both map and unmap with a regression tes=
t using n_success =3D=3D n_devices and an invalid ID.<br><br>Reproducer:<br=
>Small fixed-parameter C reproducers for both call sites are available and =
can be shared with maintainers on request. They are not included in this pu=
blic posting.<br></div>

--0000000000004cc1de06635c1235--
