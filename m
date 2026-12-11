Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2CD6606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 07:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EfybvMD2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 31818112F0F;
	Fri, 11 Dec 2026 07:35:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DD573112E12;
 Fri, 11 Dec 2026 07:35:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796974523; x=1828510523;
 h=mime-version:content-transfer-encoding:in-reply-to:
 references:subject:from:cc:to:date:message-id;
 bh=6bHBVw2mhwMvYyKUUKUHgI40qpbIscU3wJ3xvGnNCwM=;
 b=EfybvMD2vGOJie3mirJF6yxNql5msGw+hclRhc+MR4qLIYT++NfZT0Lx
 dnx53XrHLSoJMKtHMgmz9ma6Xy/rYQ5SkxfXUO5FhaVeYmN076psbIt6q
 8mSk5KK1VWqH3pR2btRBCR5gJSLs3QmF/4wWc8OhOtQ7h7qt7HJjDT2kM
 VuY1YtqwC07I1dT7ld4CVWkchit0rI7XoVErwYf0Rwlcp+QE4v6R4hdjJ
 UJ6AP4yW9qXaQhW0SwOfHOWwCk+8f3ZrI5shql/vQytaSKEIJo5Pjb/Mw
 PdTFjl+XZmJx6FM8PJo8R5q3mDRfwSbCQ0i3p5/I3Xyx+2ezknJ+vPVtY w==;
X-CSE-ConnectionGUID: FJE16BygS4mnE8w6EVnemg==
X-CSE-MsgGUID: kKqHtnXqQZWAMfUR8mziGQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5916050"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5916050"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 23:35:23 -0800
X-CSE-ConnectionGUID: d0/zP0MbQ8KVJGXo8oao2g==
X-CSE-MsgGUID: nJV3mys/TdmG2IBWWl0xiw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15918593"
Received: from kniemiec-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.140])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 23:35:17 -0800
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <1edd47f1-2d0c-4905-afd3-04c518d64d67@amd.com>
References: <20261209-amd-staging-drm-next-v2-0-8d301401c16b@amd.com>
 <20261209-amd-staging-drm-next-v2-1-8d301401c16b@amd.com>
 <6e446e3e-1cde-4121-a6f2-2582b00b94ec@amd.com>
 <27e4d10c-992d-4c61-b690-b46d9d44269a@kernel.org>
 <06304278-540e-4326-8475-0fa0ecb51ef2@amd.com>
 <179691164619.136079.9426672205250245524@jlahtine-mobl>
 <1edd47f1-2d0c-4905-afd3-04c518d64d67@amd.com>
Subject: Re: [PATCH v2 1/6] drm/sysfs: add a gpu_type attribute
From: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Cc: amd-gfx@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, nouveau@lists.freedesktop.org
To: "Lazar, Lijo" <lijo.lazar@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Christian =?utf-8?q?K=C3=B6nig?= <christian.koenig@amd.com>,
 Danilo Krummrich <dakr@kernel.org>, David Airlie <airlied@gmail.com>,
 Jani Nikula <jani.nikula@linux.intel.com>, Lyude Paul <lyude@redhat.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Mario Limonciello <mario.limonciello@amd.com>,
 Mario Limonciello <superm1@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>, Maxime Ripard <mripard@kernel.org>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Simona Vetter <simona@ffwll.ch>,
 Thomas =?utf-8?q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>, Tvrtko Ursulin <tursulin@ursulin.net>
Date: Fri, 11 Dec 2026 09:35:14 +0200
Message-ID: <179697451416.14906.4974993424935964073@jlahtine-mobl>
User-Agent: alot/0.13.dev2+g40c57d620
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Quoting Mario Limonciello (2026-12-10 16:25:43)
>=20
>=20
> On 12/10/26 08:07, Joonas Lahtinen wrote:
> > Quoting Lazar, Lijo (2026-12-10 08:06:45)
> >>
> >>
> >> On 10-Dec-26 11:07 AM, Mario Limonciello wrote:
> >>>
> >>>
> >>> On 12/9/26 11:28 PM, Lazar, Lijo wrote:
> >>>>
> >>>>
> >>>> On 10-Dec-26 2:15 AM, Mario Limonciello wrote:
> >>>>> Userspace has no generic way to tell whether a DRM device is a
> >>>>> discrete or an integrated GPU.=C2=A0 A sysfs file can be read direc=
tly by
> >>>>> scripts and udev rules, while an IOCTL needs a program to open the
> >>>>> device and issue it.
> >>>>>
> >>>>> Add a gpu_type enum to struct drm_device that drivers can set before
> >>>>> registering the device, and expose it as a read-only gpu_type file =
on
> >>>>> the card and render nodes.=C2=A0 It reads "integrated" or "discrete=
".
> >>>>>
> >>>>> The file is only present when a driver sets the type, so a driver t=
hat
> >>>>> has not been converted does not report a wrong answer.
> >>>>>
> >>>>> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
> >>>>> ---
> >>>>>  =C2=A0 Documentation/ABI/testing/sysfs-class-drm |=C2=A0 9 ++++++++
> >>>>>  =C2=A0 drivers/gpu/drm/drm_sysfs.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 38 +++++++++++++++=
+++++
> >>>>> + ++++++++++
> >>>>>  =C2=A0 include/drm/drm_device.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 25 =
++++++++++++++++++++
> >>>>>  =C2=A0 3 files changed, 72 insertions(+)
> >>>>>
> >>>>> diff --git a/Documentation/ABI/testing/sysfs-class-drm b/
> >>>>> Documentation/ABI/testing/sysfs-class-drm
> >>>>> index d23fed5e29a74..fc28b32357293 100644
> >>>>> --- a/Documentation/ABI/testing/sysfs-class-drm
> >>>>> +++ b/Documentation/ABI/testing/sysfs-class-drm
> >>>>> @@ -6,3 +6,12 @@ Description:
> >>>>>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 used to dis=
play the boot sequence.=C2=A0 If a display connected to
> >>>>>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 the device =
was used to display the boot sequence the file will
> >>>>>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 be present =
and contain "1".
> >>>>> +
> >>>>> +What:=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /sys/class/drm/...=
/gpu_type
> >>>>
> >>>> Can this be made as a generic dev_type?
> >>>>
> >>>> Thanks,
> >>>> Lijo
> >>>>
> >>>
> >>> Yeah of course.=C2=A0 Where are you going with this?=C2=A0 I wonder i=
s the enum
> >>> sufficient enough when making this generic?
> >>
> >> I thought accel type (+ any variants) could use the same.
> >=20
> > dev_type with "iGPU" or "dGPU" returns for integrated and discrete
> > GPUs respectively might make this easier to consume, indeed.
> >=20
>=20
> As we have other types of accelerators besides GPUs, I'm cautious to use =

> GPU in the name.

But that'd be only returned for the GPU devices? I'd assume you would
then return "iNPU", "dTPU" or whatever for other class of devices.

> That's why I intentionally picked 'integrated' and 'discrete'.

I'm not sure the classification of integrated vs. discrete is that
clear cut outside of GPUs, or even within GPUs.

Is it memory access over PCIe vs UMA? Is it presence of VRAM? What
about accelerator without UMA but no VRAM? Being on same SoC as CPU?

If it's about UMA or not, then wouldn't it make more sense to call
it "is_uma" or something along those lines.

Regards, Joonas
