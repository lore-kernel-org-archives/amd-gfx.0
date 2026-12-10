Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48B75606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 14:07:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fxr9sHvB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 84F56112B2C;
	Thu, 10 Dec 2026 14:07:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CC00810E067;
 Thu, 10 Dec 2026 14:07:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796911655; x=1828447655;
 h=mime-version:content-transfer-encoding:in-reply-to:
 references:subject:from:cc:to:date:message-id;
 bh=iII1mhV8Z+eXO2DL1IBsnZ7HVytI+t1u3EwSadbyK6o=;
 b=Fxr9sHvBTE7npe9iESp8RID6H32T0nlEo8BMCV1E9QJMh8YfnAMSdO3F
 IMapE+ERdASAQ0bjt7L/2CZE7mB3Ew6ZHxzKyf2kNw/lpj35nbUKqH4qe
 2Jb/7MtMQdoa7zPquK9EXrtLzwx+KwHuKzU/PQSvOJVY+NYVZ6jPx7GG0
 3SNxhVavH/38oNld6bCskBz+bSZ63bXHYHxIz6q8uC3tHu4wglSeKCEEW
 UKcok/+QK4rcZIx1NbAC2RPtFePbMy9Mwj2P35I+pWnIr79ehEuLxfGrF
 uGOdxxfZXDeL9vHid6H1ObAAWYsmzXdAq4gKsqaIOIsFXhEsGbw3n5OKr g==;
X-CSE-ConnectionGUID: mU5FQgWMTZCcTzMsVl5rPA==
X-CSE-MsgGUID: 8gNhmdLYTsWVGJnky7RA8w==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5779494"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5779494"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 06:07:34 -0800
X-CSE-ConnectionGUID: XcCUeMaORD+F9Zek03eoOA==
X-CSE-MsgGUID: rtlnFw1wQsWzJW+xp8LWjA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15704205"
Received: from hrotuna-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.215])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 06:07:28 -0800
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <06304278-540e-4326-8475-0fa0ecb51ef2@amd.com>
References: <20261209-amd-staging-drm-next-v2-0-8d301401c16b@amd.com>
 <20261209-amd-staging-drm-next-v2-1-8d301401c16b@amd.com>
 <6e446e3e-1cde-4121-a6f2-2582b00b94ec@amd.com>
 <27e4d10c-992d-4c61-b690-b46d9d44269a@kernel.org>
 <06304278-540e-4326-8475-0fa0ecb51ef2@amd.com>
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
Date: Thu, 10 Dec 2026 16:07:26 +0200
Message-ID: <179691164619.136079.9426672205250245524@jlahtine-mobl>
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

Quoting Lazar, Lijo (2026-12-10 08:06:45)
>=20
>=20
> On 10-Dec-26 11:07 AM, Mario Limonciello wrote:
> >=20
> >=20
> > On 12/9/26 11:28 PM, Lazar, Lijo wrote:
> >>
> >>
> >> On 10-Dec-26 2:15 AM, Mario Limonciello wrote:
> >>> Userspace has no generic way to tell whether a DRM device is a
> >>> discrete or an integrated GPU.=C2=A0 A sysfs file can be read directl=
y by
> >>> scripts and udev rules, while an IOCTL needs a program to open the
> >>> device and issue it.
> >>>
> >>> Add a gpu_type enum to struct drm_device that drivers can set before
> >>> registering the device, and expose it as a read-only gpu_type file on
> >>> the card and render nodes.=C2=A0 It reads "integrated" or "discrete".
> >>>
> >>> The file is only present when a driver sets the type, so a driver that
> >>> has not been converted does not report a wrong answer.
> >>>
> >>> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
> >>> ---
> >>> =C2=A0 Documentation/ABI/testing/sysfs-class-drm |=C2=A0 9 ++++++++
> >>> =C2=A0 drivers/gpu/drm/drm_sysfs.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 38 ++++++++++++++++++=
++=20
> >>> + ++++++++++
> >>> =C2=A0 include/drm/drm_device.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 25 +++=
+++++++++++++++++
> >>> =C2=A0 3 files changed, 72 insertions(+)
> >>>
> >>> diff --git a/Documentation/ABI/testing/sysfs-class-drm b/=20
> >>> Documentation/ABI/testing/sysfs-class-drm
> >>> index d23fed5e29a74..fc28b32357293 100644
> >>> --- a/Documentation/ABI/testing/sysfs-class-drm
> >>> +++ b/Documentation/ABI/testing/sysfs-class-drm
> >>> @@ -6,3 +6,12 @@ Description:
> >>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 used to displa=
y the boot sequence.=C2=A0 If a display connected to
> >>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 the device was=
 used to display the boot sequence the file will
> >>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 be present and=
 contain "1".
> >>> +
> >>> +What:=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /sys/class/drm/.../g=
pu_type
> >>
> >> Can this be made as a generic dev_type?
> >>
> >> Thanks,
> >> Lijo
> >>
> >=20
> > Yeah of course.=C2=A0 Where are you going with this?=C2=A0 I wonder is =
the enum=20
> > sufficient enough when making this generic?
>=20
> I thought accel type (+ any variants) could use the same.

dev_type with "iGPU" or "dGPU" returns for integrated and discrete
GPUs respectively might make this easier to consume, indeed.

Regards, Joonas

> Thanks,
> Lijo
