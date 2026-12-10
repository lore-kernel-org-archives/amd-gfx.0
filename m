Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5654606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 05:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jCzXuZfj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6166010E287;
	Thu, 10 Dec 2026 05:37:46 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 44B2210E287;
 Thu, 10 Dec 2026 05:37:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AD7314490D;
 Thu, 10 Dec 2026 05:37:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9531A1F0092B;
 Thu, 10 Dec 2026 05:37:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796881059;
 bh=9ProfJQIDV+pyZB7D4hD40LXna7X36p194FvMaAP2FE=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=jCzXuZfjU3eBe/rq7lT7vsYElsJRfv5qcb9k6A0OzD+ucmB1G1VlvIedU9Aw9+93B
 a0EoCUd5qZ9wZq1ggEGWISyIwJr6LemF/hiuXY/r4yZhPkEejIemKFtiE6Wv2e3Xk4
 m8KaC6XRqBrk/ZT3nQICHIOOjcwrCFJVgislun1nATU/cfpDpeeuN91UbUhvYhvCIt
 lQ4kCeV/XnCNOqGRCrb/BaEA8cF+TTyoUEdVFRGYaobNTJYmqiq28fQLWvG0CdlyfA
 4D3LO9sNITtiRoL3jrBFI1mZO3i5PDLXyBt+V4HOaQHa4J/1Ez3X0Jv/SDIMbupxtj
 q4USLU4YlhYtQ==
Message-ID: <27e4d10c-992d-4c61-b690-b46d9d44269a@kernel.org>
Date: Wed, 9 Dec 2026 23:37:36 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/6] drm/sysfs: add a gpu_type attribute
To: "Lazar, Lijo" <lijo.lazar@amd.com>,
 Mario Limonciello <mario.limonciello@amd.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Tvrtko Ursulin
 <tursulin@ursulin.net>, Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, nouveau@lists.freedesktop.org
References: <20261209-amd-staging-drm-next-v2-0-8d301401c16b@amd.com>
 <20261209-amd-staging-drm-next-v2-1-8d301401c16b@amd.com>
 <6e446e3e-1cde-4121-a6f2-2582b00b94ec@amd.com>
Content-Language: en-US
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <6e446e3e-1cde-4121-a6f2-2582b00b94ec@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/26 11:28 PM, Lazar, Lijo wrote:
> 
> 
> On 10-Dec-26 2:15 AM, Mario Limonciello wrote:
>> Userspace has no generic way to tell whether a DRM device is a
>> discrete or an integrated GPU.  A sysfs file can be read directly by
>> scripts and udev rules, while an IOCTL needs a program to open the
>> device and issue it.
>>
>> Add a gpu_type enum to struct drm_device that drivers can set before
>> registering the device, and expose it as a read-only gpu_type file on
>> the card and render nodes.  It reads "integrated" or "discrete".
>>
>> The file is only present when a driver sets the type, so a driver that
>> has not been converted does not report a wrong answer.
>>
>> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
>> ---
>>   Documentation/ABI/testing/sysfs-class-drm |  9 ++++++++
>>   drivers/gpu/drm/drm_sysfs.c               | 38 +++++++++++++++++++++ 
>> ++++++++++
>>   include/drm/drm_device.h                  | 25 ++++++++++++++++++++
>>   3 files changed, 72 insertions(+)
>>
>> diff --git a/Documentation/ABI/testing/sysfs-class-drm b/ 
>> Documentation/ABI/testing/sysfs-class-drm
>> index d23fed5e29a74..fc28b32357293 100644
>> --- a/Documentation/ABI/testing/sysfs-class-drm
>> +++ b/Documentation/ABI/testing/sysfs-class-drm
>> @@ -6,3 +6,12 @@ Description:
>>           used to display the boot sequence.  If a display connected to
>>           the device was used to display the boot sequence the file will
>>           be present and contain "1".
>> +
>> +What:        /sys/class/drm/.../gpu_type
> 
> Can this be made as a generic dev_type?
> 
> Thanks,
> Lijo
> 

Yeah of course.  Where are you going with this?  I wonder is the enum 
sufficient enough when making this generic?

>> +Date:        December 2026
>> +Contact:    Linux DRI developers <dri-devel@vger.kernel.org>
>> +Description:
>> +        This file indicates whether the device is an integrated or a
>> +        discrete GPU.  It contains "integrated" or "discrete".  The
>> +        file is not present if the driver does not report the GPU
>> +        type.
>> diff --git a/drivers/gpu/drm/drm_sysfs.c b/drivers/gpu/drm/drm_sysfs.c
>> index 7b16d32b6ff65..5307c251981ba 100644
>> --- a/drivers/gpu/drm/drm_sysfs.c
>> +++ b/drivers/gpu/drm/drm_sysfs.c
>> @@ -543,8 +543,46 @@ static const struct attribute_group 
>> display_attr_group = {
>>       .is_visible = boot_display_visible,
>>   };
>> +static ssize_t gpu_type_show(struct device *dev, struct 
>> device_attribute *attr,
>> +                 char *buf)
>> +{
>> +    struct drm_minor *minor = dev_get_drvdata(dev);
>> +
>> +    switch (minor->dev->gpu_type) {
>> +    case DRM_GPU_INTEGRATED:
>> +        return sysfs_emit(buf, "integrated\n");
>> +    case DRM_GPU_DISCRETE:
>> +        return sysfs_emit(buf, "discrete\n");
>> +    default:
>> +        return -ENODEV;
>> +    }
>> +}
>> +static DEVICE_ATTR_RO(gpu_type);
>> +
>> +static struct attribute *gpu_type_attrs[] = {
>> +    &dev_attr_gpu_type.attr,
>> +    NULL
>> +};
>> +
>> +static umode_t gpu_type_visible(struct kobject *kobj, struct 
>> attribute *a,
>> +                int n)
>> +{
>> +    struct drm_minor *minor = dev_get_drvdata(kobj_to_dev(kobj));
>> +
>> +    if (minor->dev->gpu_type == DRM_GPU_UNKNOWN)
>> +        return 0;
>> +
>> +    return a->mode;
>> +}
>> +
>> +static const struct attribute_group gpu_type_attr_group = {
>> +    .attrs = gpu_type_attrs,
>> +    .is_visible = gpu_type_visible,
>> +};
>> +
>>   static const struct attribute_group *card_dev_groups[] = {
>>       &display_attr_group,
>> +    &gpu_type_attr_group,
>>       NULL
>>   };
>> diff --git a/include/drm/drm_device.h b/include/drm/drm_device.h
>> index 75f030d027ee4..bae2acfd51d4f 100644
>> --- a/include/drm/drm_device.h
>> +++ b/include/drm/drm_device.h
>> @@ -67,6 +67,21 @@ enum switch_power_state {
>>       DRM_SWITCH_POWER_DYNAMIC_OFF = 3,
>>   };
>> +/**
>> + * enum drm_gpu_type - kind of GPU a &drm_device drives
>> + */
>> +enum drm_gpu_type {
>> +    /** @DRM_GPU_UNKNOWN: The driver does not report the GPU type. */
>> +    DRM_GPU_UNKNOWN = 0,
>> +    /**
>> +     * @DRM_GPU_INTEGRATED: An integrated GPU, for example an APU or SoC
>> +     * GPU sharing system memory.
>> +     */
>> +    DRM_GPU_INTEGRATED,
>> +    /** @DRM_GPU_DISCRETE: A discrete GPU. */
>> +    DRM_GPU_DISCRETE,
>> +};
>> +
>>   /**
>>    * struct drm_device - DRM device structure
>>    *
>> @@ -105,6 +120,16 @@ struct drm_device {
>>        */
>>       struct device *dma_dev;
>> +    /**
>> +     * @gpu_type:
>> +     *
>> +     * Whether the device is a discrete or an integrated GPU. Drivers 
>> that
>> +     * know should set this before calling drm_dev_register(). It is
>> +     * exposed to userspace through the "gpu_type" sysfs attribute, 
>> which
>> +     * is hidden while this is %DRM_GPU_UNKNOWN.
>> +     */
>> +    enum drm_gpu_type gpu_type;
>> +
>>       /**
>>        * @managed:
>>        *
>>
> 

