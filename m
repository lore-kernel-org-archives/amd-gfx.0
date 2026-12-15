Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B6A606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 14:41:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=OYkcwpJQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EBB6410E8BE;
	Tue, 15 Dec 2026 14:41:05 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6991110FF8E
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 14:31:26 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797345084; mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PGFtZC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:ml760+yR4nd05t8zo4F4tC8z7Vpk
 weNCkXy347K6gxv+sJhnVjYL69BZd1vyahGC/6m4+vaVj11w9XYs2upmWbXTYBlFSNNDKtmmuSd
 k/m82xjS0HYSPU4JNs9KygnMAGdGN/uG6QJ/EIstvMw8uapLCf4Eq9ZTwHclINR5RQZMm583wXM
 GHQ3BFKj23RN75ztQtVpktRZpYf40gzEQmf8/9pnhkotUnTpVxcvzv6mrGURfiv0zHn6Q77odJU
 NEFikKFEx4cahBJYvU7UZqIEhEjwIsCKIeuIzjIvXbVqNltleixZhvqbe7kRaj/IjLdXsz1KY+A
 nBir2J+WeZjFYA==;
Message-Instance: m=1; h=sha256: waTwJQA0LaZAAdAWul0HZecIu97FpenyrWYnVVNw3Vk=:
 zpqW8Jn8jP35bH2FB8KItI00x7DDlHHIARqQJ925R7Q=, sha512:
 t5sqQmwx7jFPcD9xK+wRymJ7yusEuNnuKWHx6nN4PgFFT38XmSCvoKKhOqw2l0BIKuWU3CP/89Yo5dtIbbC/Tg==:
 KXGTrPlR+wCfZoHmgwQiX+yoWDgowSjv2h48DjIebw2wt9obocrLkvSamobmje1YHKnpIZTFmdT7/3Vws8O9YQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797345052; x=1797949852; i=w_armin@gmx.de;
 bh=93llnatHRYthCfsoX8I+cm1cjYS9NGrryV6RoEv3428=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=OYkcwpJQounLCLuAAgpzByn80wvG0cP92m11p7+rU/l30ntaJBMGGe0/cVbMU16X
 Zoi9ZjlGHA1PbUv1sBOBtaUVB4qHx+CHWuZ6KHceLCitoLgD3DTLRVJA1XmXKk3d4
 hg4iQHjhVSZmLPugyyp+svs39+oAaCW7XRxPvS6gFV1Ui9JSFGpq7xnwMjWraC9fn
 J7TIyP5z/jPULywpPprp4qTDPYlk7nNUQuiiIdZYSDKaFHe+BnY2SxlzN+dpMQ4FS
 nAfktU0v54sceNCASwCF+8XlzP2QF4REiEmbINEOZLvjsC3fGfEXEjjngl5QcZj1c
 rkvyHZviy5E06wdLDQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1Mo6qv-1yAvUl2J6B-00pbpi; Tue, 15
 Dec 2026 15:30:52 +0100
Message-ID: <c9c70ca4-826f-435b-83a8-1b41db084f91@gmx.de>
Date: Tue, 15 Dec 2026 15:30:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 00/10] Add support for a DRM backlight capability
To: Hans de Goede <johannes.goede@oss.qualcomm.com>,
 Mario Limonciello <mario.limonciello@amd.com>,
 dri-devel@lists.freedesktop.org, harry.wentland@amd.com,
 Simona Vetter <simona@ffwll.ch>, Alex Deucher <alexander.deucher@amd.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>
Cc: Xaver Hugl <xaver.hugl@gmail.com>, amd-gfx@lists.freedesktop.org,
 "open list:INTEL DRM DISPLAY FOR XE AND I915 DRIVERS"
 <intel-gfx@lists.freedesktop.org>,
 "open list:INTEL DRM DISPLAY FOR XE AND I915 DRIVERS"
 <intel-xe@lists.freedesktop.org>, Mario Limonciello <superm1@kernel.org>
References: <20260624165751.2014759-1-mario.limonciello@amd.com>
 <3566a1c5-c273-4928-9a07-56064c0936f0@oss.qualcomm.com>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <3566a1c5-c273-4928-9a07-56064c0936f0@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:SdxUHFfTb7aoVhK9ulGsqwerWEFKMzPbRUpP4DFMVHwccxP9mZX
 UcTGroJKg0AG2n66CRgD4a/2seGxQYUu/jFMkfpqIEVyq5DuWJa922xSeHX5z3TXOGNCboM
 DY1FlVe0HnA4aB7HPxh7OkZ40UeEUXP/IaaKPI90I//YB+2oOQuigihF66Mwuu3dyTs5/x4
 lZUjgCfgsnRp3EeiIQX1A==
UI-OutboundReport: notjunk:1;M01:P0:fLj57RtIjz0=;gEnYCkVOtqNoVtRNMOmmWIXLh1A
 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
 uz03dbFW6E6xod32jUK+/CJ3
X-Mailman-Approved-At: Tue, 15 Dec 2026 14:41:05 +0000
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
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 21.07.26 um 19:50 schrieb Hans de Goede:
> Hi Mario,
>=20
> On 24-Jun-26 18:57, Mario Limonciello wrote:
>> From: Mario Limonciello (AMD) <superm1@kernel.org>
>>
>> At Display Next Hackfest 2026 we reviewed progress moving brightness
>> control into the DRM connector properties.
>>
>> There is a range LUMINANCE property that will default to 0->0.
>> Once a driver attaches a backlight it will be updated to 1->max.
>> If the panel supports the minimum backlight turning off the display
>> the range can later be updated to 0->max instead of 1->max.
>>
>> The legacy sysfs interface is synchronized with the DRM connector.
>> When a compositor using this feature is loaded, sysfs writes are disabl=
ed
>> to prevent legacy tools from going out of sync with the compositor.
>>
>> This has an implementation initially for amdgpu, i915, and Xe with eDP
>> connectors.  It can be extended to other connectors like DP for display=
s
>> that can be controlled via DDC as well later.
>=20
> First of all thank you very much for working on this.
>=20
> I'm a bit late to the party, since I only became aware of this
> patch-set recently through:
> https://blog.sebastianwick.net/posts/display-next-hackfest-2026/
>=20
> Overall this looks pretty good to me.
>=20
> My main remark is related to non acpi_backlight=3Dnative backlight
> control.
>=20
> When I first started working on implementing backlight control
> as a DRM connector property I never got further than a whole
> bunch of prep working making sure that all backlight drivers
> (and all drm/kms driver backlight code) were using / honoring
> acpi_video_get_backlight_type() resp. its special
> acpi_video_backlight_use_native() variant.
>=20
> This prep work was meant to allow the drm connector prop code
> to deal with the case where e.g. the backlight code from
> drivers/acpi/acpi_video.c (acpi_backlight=3Dvideo) should be used as
> is the case on many older laptops.
>=20
> The prep work basically made sure that all backlight hw/fw
> interface selection handling (on x86) goes through
> drivers/acpi/video_detect.c . To have a single source of
> truth of which backlight control method should be used.
>=20
> Looking at e.g. "[PATCH v6 07/10] drm/amd/display: use drm
> backlight" then this is partly honored since
> amdgpu_dm_register_backlight_device() starts with:
>=20
>          if (!acpi_video_backlight_use_native()) {
>                  drm_info(drm, "Skipping amdgpu DM backlight registratio=
n\n");
>                  /* Try registering an ACPI video backlight device inste=
ad. */
>                  acpi_video_register_backlight();
>                  return;
>          }
>=20
> and the added drm_backlight_link() call happens later and thus
> gets skipped if the acpi_video_backlight_use_native() check fails,
> but any non native backlight devices never get linked.
>=20
> What IMHO needs to happen (perhaps in a follow-up series) is:
>=20
> If the acpi_video_backlight_use_native() call returns false then
> replace the acpi_video_register_backlight() call with a new:
>=20
> drm_backlight_handle_non_native_bl(internal_panel_drm_connector, pci_dev=
);
>=20
> function which does the following:
>=20
> 1. Call acpi_video_get_backlight_type() and cache the type it returns
> and on acpi_backlight_none bail from the function.
>=20
> 2. Add a new acpi_video_register_single_backlight(), which takes
> a pci_dev pointer as argument and then only registers the acpi_video
> backlight matching that PCI device, see the parent handling in
> acpi_video_dev_register_backlight().
>=20
> This new function then returns the registered backlight on success
> or NULL (or maybe an ERR_PTR()?).
>=20
> 3. If the type is acpi_backlight_video call
> acpi_video_register_single_backlight() and link the returned
> backlight instead of the native one.
>=20
> 4. For other types register a backlight notifier which listens for
> new backlight drivers to show up and then checks those against
> the cached type. And on a successful match, link the new
> backlight device to the connector.
>=20
> This is for drivers/platform/x86 backlight drivers, like
> dell-laptop on old Dell Latitudes which will typically not
> be in the initramfs, while the GPU driver will be in
> the initramfs.
>=20
> 5. After registering the notifier, check if a backlight device
> of the expected type has not already been registered beforehand
> and if yes, link it and remove the notifier.
>=20
> Stating the obvious: 5. needs to be done last to avoid a race
> between checking for the backlight device already being there
> and a new backlight getting registered.
>=20
> I specifically have retained a bunch of old laptops which use
> the acpi_backlight_vendor and acpi_backlight_native methods to
> test this. I even have one with 2 GPUs which IIRC both
> work with acpi_backlight=3Dvideo and I can switch which one
> drivers the panel in the BIOS.
>=20
> Regards,
>=20
> Hans

Hi,

i stumbled on this by chance while reading about the nvidia-wmi-ec=20
backlight issue, and i think that the core architecture of acpi-video
is broken.

The ACPI Video extensions specifies that inside the scope of the=20
video-capable device (i.e. the GPU device), each connector is represented =
by
a subdevice. Each subdevice reports a address (via _ADR) that can be=20
used by the GPU driver to map each subdevice to a connector.

AFAIK both amdgpu, radeon and i915 can retrieve this mapping information
from the video BIOS, so instead of introducing a large amount of glue=20
code to fit the existing acpi_video driver into the DRM connector=20
infrastructure, i suggest that we instead replace acpi_video with proper=
=20
ACPI support for DRM connectors.

The Windows Display driver model allows drivers to attach a firmware ID
to each video output, so that the subsystem code can match each video=20
output to the associated ACPI subdevice. I think that we should copy=20
this mechanism so that each DRM connector gets a ACPI handle.

Once the DRM connectors are properly linked with ACPI we can implement=20
the same strategy used by Window for determining the backlight interface=
=20
to use:

https://learn.microsoft.com/en-us/windows-hardware/drivers/display/support=
ing-brightness-controls-on-integrated-display-panels

Basically we prefer native backlight control and fall back to ACPI=20
backlight control if necessary on a given connector.

This would allow us to replace acpi_video with a general purpose support=
=20
library inside the DRM subsystem, so no complex glue code would be
necessary anymore. The resulting ACPI backlight would be managed by the=20
DRM subsystem and fit nicely with the DRM backlight capability.

(This would also fix power management for those ACPI subdevices, as=20
currently they are always forced into D0 during boot).

What is your opinion about this approach?

Thanks,
Armin Wolf

>>
>> The following compositors have implemented matching support:
>>   * Kwin: https://invent.kde.org/plasma/kwin/-/merge_requests/9298
>>   * Mutter: https://gitlab.gnome.org/swick/mutter/-/commits/wip/kms-lum=
inance-prop
>>   * Wlroots: https://gitlab.freedesktop.org/wlroots/wlroots/-/merge_req=
uests/5384
>>
>> ---
>> v5->v6:
>>   * Rebase on drm-next
>>   * Drop patch 7/11 (Move backlight tracing out of the dc lock)
>>
>> Mario Limonciello (AMD) (10):
>>    Revert "backlight: Remove notifier"
>>    backlight: add kernel-internal backlight API
>>    drm: link connectors to backlight devices
>>    DRM: Add support for client indicating support for luminance
>>    drm/amd/display: Pass up errors reading actual brightness
>>    drm/amd/display: Allow backlight registration to fail
>>    drm/amd/display: use drm backlight
>>    drm/amd/display: Drop brightness caching in amdgpu_dm
>>    drm/bridge: auto-link panel backlight in bridge connector
>>    drm/i915/display: use drm backlight
>>
>>   drivers/gpu/drm/Kconfig                       |   1 +
>>   drivers/gpu/drm/Makefile                      |   1 +
>>   .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 111 ++---
>>   .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h |  13 -
>>   drivers/gpu/drm/bridge/panel.c                |  15 +
>>   .../gpu/drm/display/drm_bridge_connector.c    |  15 +-
>>   drivers/gpu/drm/drm_atomic_helper.c           |   7 +
>>   drivers/gpu/drm/drm_atomic_uapi.c             |  59 ++-
>>   drivers/gpu/drm/drm_backlight.c               | 445 +++++++++++++++++=
+
>>   drivers/gpu/drm/drm_connector.c               |  63 +++
>>   drivers/gpu/drm/drm_drv.c                     |   8 +
>>   drivers/gpu/drm/drm_file.c                    |   5 +
>>   drivers/gpu/drm/drm_ioctl.c                   |  15 +
>>   drivers/gpu/drm/drm_mode_config.c             |   7 +
>>   drivers/gpu/drm/drm_mode_object.c             |  66 ++-
>>   drivers/gpu/drm/drm_property.c                |   6 +
>>   drivers/gpu/drm/drm_sysfs.c                   |  28 +-
>>   .../gpu/drm/i915/display/intel_backlight.c    |   4 +
>>   drivers/gpu/drm/i915/display/intel_dp.c       |   8 +
>>   drivers/video/backlight/backlight.c           |  97 ++++
>>   include/drm/drm_backlight.h                   |  51 ++
>>   include/drm/drm_bridge.h                      |   1 +
>>   include/drm/drm_connector.h                   |   8 +
>>   include/drm/drm_file.h                        |   8 +
>>   include/drm/drm_mode_config.h                 |   5 +
>>   include/linux/backlight.h                     |  63 +++
>>   include/uapi/drm/drm.h                        |  22 +
>>   27 files changed, 1046 insertions(+), 86 deletions(-)
>>   create mode 100644 drivers/gpu/drm/drm_backlight.c
>>   create mode 100644 include/drm/drm_backlight.h
>>
>>
>> base-commit: 0e8233409d4f6def051dd42a432c6815bb780d78

