Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A58606A687
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 06:07:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uyZi9NYh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C70A610E486;
	Thu, 10 Dec 2026 06:07:06 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010027.outbound.protection.outlook.com
 [40.93.198.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E93441124F6;
 Thu, 10 Dec 2026 06:07:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yDkl+KGbYF6KankH96BCWJVJ6eE0h+WAHF9mKyE2MnntxszP2OU/ET6QGB6tVFcI73ano2e55gIfMhb3wapNKqyP9fXCW2+20DzBeN6WJLFG7P+8/lRCKn8m+fTsHLZk6yHsPGMlZEE+TJu6hY9HKfnwrXxsHa7mULMBX5kMEcAPDg3dj/VZrJJ7JQLr6AYFc16NztdOLLriEevo0c8qOcWaddZ5i/yX79/IY3baV+YR4suOWhGJSJsuvW0+7Pq6wQXhncFajsPKraRepSyBrqxWv1cwnVB8ZetN0ZzuUQRkDiNaZYo1NdPP4VmyaTBi88rvOtXPU/vrIqZeNH50MA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GuiGbns6uilCE5SxzQ+Q7kvXqmcZe6x9iTRNtbb611I=;
 b=jsNAjMjJvtPadjcgmokOtKbky/gPBB3Q2F79Id/Bu3BfNvVDQaJBSgh+CH/OVhpsHFb2mDfRM9GfpGBomVxUkidY9WCHQeK6oyjUUBwKka+SmY3Arebh7f118AAa33J7zhxzkG5n8Cmdf6pmDycVWL5NZ0tyZmqxIk1Y8M+zcsFxeip2ffB58mi6QckHEbe5f7d89WkuVDHRI5Xicz+X6I8MMGQU8X9+OSxc2ynC4283mJvbDO9tZdHMyyF1Q8T1NR3X1yUY4KNhPjqUEpi7iBPiFF3NJh2lCefu8vcb+xeQLJaFedQ4RRgT+SAFSyjWpbTN79w24Y9K+TU+4tb2sA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GuiGbns6uilCE5SxzQ+Q7kvXqmcZe6x9iTRNtbb611I=;
 b=uyZi9NYhaoeIXpEQ5/XCI7U0KKBnVME+P6+3qxQrPtp2DJnlyW7BTXmY1/4nMlqMe2S2XEjVWOIy4uB4+gorZl5Ny7uhcqkoECmyyirnOmqGn4nqClBKpurXmNeoy88h4YZ9GsZfBG3AijFvpdSS/ka0PkFwO6T2VmReqMQkBrg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA0PR12MB7091.namprd12.prod.outlook.com (2603:10b6:806:2d5::17)
 by SJ0PR12MB7065.namprd12.prod.outlook.com (2603:10b6:a03:4ae::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 06:06:55 +0000
Received: from SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc]) by SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 06:06:55 +0000
Message-ID: <06304278-540e-4326-8475-0fa0ecb51ef2@amd.com>
Date: Thu, 10 Dec 2026 11:36:45 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/6] drm/sysfs: add a gpu_type attribute
To: Mario Limonciello <superm1@kernel.org>,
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
 <27e4d10c-992d-4c61-b690-b46d9d44269a@kernel.org>
Content-Language: en-US
From: "Lazar, Lijo" <lijo.lazar@amd.com>
In-Reply-To: <27e4d10c-992d-4c61-b690-b46d9d44269a@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA0PR01CA0007.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:80::6) To SA0PR12MB7091.namprd12.prod.outlook.com
 (2603:10b6:806:2d5::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA0PR12MB7091:EE_|SJ0PR12MB7065:EE_
X-MS-Office365-Filtering-Correlation-Id: fe69c7e6-363c-4f7f-a54b-08df5683cad9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|7416014|376014|366016|11063799006|5023799004|4143699003|6133799003|261009223027099003|921020|22082099003|18002099003|261026140227099003|56012099006|261028144727099003|261102123227099003|261026121527099003|261022105027099003|10067099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: 3opHNs/WU1VzJgDvBuUaLwQJbKuNu8sFRDkUX3J6zqsvNMcMY1b+vnQifp5Ab3Py1it1ivL9ZpebFr1/QEa5sx0k50XWBcmZiqr3SdWxgPncJvjokEl3HK+BuvwsNe09m6Kk6MrawoDQBx/pL1RMIBP9NtyDNIXAMBow7IaUsjKF4klrf4HPpwyisFpVDIjLaehdreu6gRuEXMbtp9XhwrOJFQi5gMq/FAb5se2ntVfBlLwgNkJNdxp0GR+f/VnGfOQHW/79nP316LlCYzjr7/qakNHF6gbFgE1z6XVAByUJ1ZAMD6VD0ixhJRfDu7oj1QaLjnyKFdnnfUIpcRLDVkrcZcrWvDDDClGpD4FEWLzZQPPDL4wg6XOVJ27FRJD+QeA+4PIxkMeHz8B6AuPT3//RaW0nNHNrzcWOKKafdy3v2Sh2t9znlRpvG2/H6N/FYdg63msFwoW0vlgp/3cXcNBAIRonTDOWo7u9LDaBhSc7O2Dk0dFwOeohhT6J+MJVonHOv0Gs5Vgck2gYdsWsUFwD3WkzRv0l1Y3wJHUsYd1F7RQbafczgtr+iZdm3wenAlgUN57+aPHeAVZ+uili6Mx3TSIVAQ3xc7obEns0aqi97CLTo967ntjUUtWqmv7mmTXUQ5/r0Z0YaKQRoLl4zdTupfS0cykPn+SqrG51KX4j26kgk3DM4atDaAqeZcGlup8IJiYXjWirHJmZ8jb8mg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA0PR12MB7091.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(7416014)(376014)(366016)(11063799006)(5023799004)(4143699003)(6133799003)(261009223027099003)(921020)(22082099003)(18002099003)(261026140227099003)(56012099006)(261028144727099003)(261102123227099003)(261026121527099003)(261022105027099003)(10067099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U1RpZmFlMXZSUmM2YUtqNzlJUWtKUUZ4NS9UODFhdEJiWnlYMjZhUEUyakI5?=
 =?utf-8?B?TkhGOW1WSFY3eGF6RDB3NTByT0ZWWmJvTTgzbGF5SWROdVJDSWZvUkpaRkRk?=
 =?utf-8?B?aE1Scmh1cmF2VnVzT1o5NU9UbDF0WEhERnRBSHdkQ0ZER0s5UjVSaXdjdUVR?=
 =?utf-8?B?ZkNRVTU0MFArK05xWE51RW95RzA4a3hDcVgyRXdpeFhJODZkdFVFN3RDaWQ3?=
 =?utf-8?B?TGNQQXVyTUZRUXdXMXpQR0RYVkwvaHlLZWhFblY5c1lYcmVURFVFN1hJeVhw?=
 =?utf-8?B?MmVIYzg4b215WVBEaXhYV1pTY3k0ZWMyOFdSQXhVbkwyVXJSNUVzdlpvUTM2?=
 =?utf-8?B?bXY0ZUQ0SXdVUjRTZ2hxYXlDTU9uV1lTUE1DNUlaZnZsYXFiWXBhYkFqOWdJ?=
 =?utf-8?B?MmExWUdzN01ZbjJCU3hLYkFnY1c3RmFvYWJoY0RkQ25kdXJTSklzamliczNu?=
 =?utf-8?B?WFpFRHJVMjRONytiUDFBRnFJMURYQ2pGalJLbGhIZHRYRDI1MDYvL3pmSzBj?=
 =?utf-8?B?a0UwZmQwOWsxWVhmY1VzV2FEWlR0UmczWEhzQkZ6VEduU1c0bjBMclFpWGEx?=
 =?utf-8?B?RzdPMW96SEZTVDVaKytuSmVOVkRHbjJXLzh4U290RUs3K2Yzd1RrRTk4dEtF?=
 =?utf-8?B?aEJvaDhJMVlsazdFZXdRenBwT3BpeVVVbFhVRXBJTnNmbDZjVGhQQldYZEli?=
 =?utf-8?B?ZmJGWnpNQ0FMSUJLbFkrZVpZODhzQlVmL1ljWnd0bHJKdmwxWXhiaTl2U1g4?=
 =?utf-8?B?c0phYWJzdWVGcGdCdzEzeS9DQTY1dzhiTWt0Y2pwNEJ0Ykx6M1p4NFVQMWhx?=
 =?utf-8?B?MUVFOHdhbVpsTDZpbmsySGpsQlRvbjBuN0NuNWRvVDhPWXdCMnNRWVVaSmhY?=
 =?utf-8?B?bzNQck1TZUdlRnZCZGhRSDhiTCs5YzZmMVRzYmxRYlk2em8yU1pzTEYwNDZz?=
 =?utf-8?B?MkxsTFI2TXQwYjVPc2RvbFdheDFPZmo3ZkpZaWxUcndDbm1BOU1zRStLait2?=
 =?utf-8?B?ZWs4U2hEbCtobnRNOXFVTEtJU09NR3ZWQk9nK1k0VndHbVBJT2UvM0dBRmJI?=
 =?utf-8?B?OGR3UXBOazI1NlBjdHEzczFoMjI0empQN0RmU3o1SmJOakRVRmhzODFtVWhU?=
 =?utf-8?B?Qkt0OG5DUDcwZjVwTE5CMXZTVG5lYkpoTm94bHlVdVVzZjF2K2UvOHBXVDBJ?=
 =?utf-8?B?WnFCRmhSOGFvN251TXJ0U1pVa1YrcnBKekp6Mld1R3F0c0M2YVR3VndraFlF?=
 =?utf-8?B?bHFhd3FpL0FzMVNCQkt3NDB3d0ZsV04zUkNsVkR6bW5pbmZRWWhOeTN1SVJt?=
 =?utf-8?B?K3JMMmZIL1BldGZoMXd5aEliRnNYbkwraGVDeUJJUExLUlpLRnhLYlRYQ0hB?=
 =?utf-8?B?OGdSaEs1VHA1WWt5c3BXN0ZDVElPNngwTGFRUEM0WW12Z2pEZUhUTXpwOUFQ?=
 =?utf-8?B?L2ppRFFsNWJFZ3k3T2VFWThxRkt5WTY4dWQ0VSt6aVg2S0Z4MThaazFUeUtL?=
 =?utf-8?B?OGtyQ1dBWldibVJkOWlML3NHaEZ5bWdTdXRSTU9OQmEycTNMZ25lelRpQ0JO?=
 =?utf-8?B?KzZzSkgrNlllck1YeDJxNktsVFNhSVVJMWFyVUVPUjZpRGFvK0I2VDk5cGtU?=
 =?utf-8?B?QnFGL0pqRU9pUFZmZks0VStKcUhEbHVaaWVjcllqaWFNa1ZDeGJqeHRsT3Jm?=
 =?utf-8?B?TmtMaXpPcnkzZ3h3VkpCdlZlVnlSd0Z6TjFsN05CSERuQi9Ib1VGWkVXdXFO?=
 =?utf-8?B?Q2JmVXBkZmlBZkdFYUIycVFuaGJnaUsyUjZNUU1pbEdQVEdYYW5CeEpJN2RH?=
 =?utf-8?B?ZDRSRk1TSi9TNGxHYVIzVFNqcmhDUkt4YUFRVE1Md0JxMVFqckNkYTg2RVlS?=
 =?utf-8?B?ZTJ4Yk5ER01XSkZmdEVVa2tsVFpxTWg4SkFVampTZUV5Y04va1N6NHdKZ1RM?=
 =?utf-8?B?YlJjMnRCd1R0TERoL3Jlb2dNMTJwZytvbnYrc1V0S2NmYWFDcFhZL1Q4b3Js?=
 =?utf-8?B?V09GbzdwYkMxUTlBQXpzZHNmSHZ0WUNBN2VEWnYrUUh2bWtuMS84ZHJlNlh1?=
 =?utf-8?B?UG02MFZ0Nm5BVTZBc1BOL3MxNnlBQ1I3VkEwQ0ZGaEgycEhVZE00QmgwY25R?=
 =?utf-8?B?RDZsdm45Z2ZuTVVGMitHMVlJTFFnU2M3MzFjaS90c3YwSW5idEFhaG5BUlRk?=
 =?utf-8?B?R2JRMzl6NURkRFNxbjBhMG5pYkVHUmNObm9OcU4xZzdOZnlwR21KZnJYMmpQ?=
 =?utf-8?B?VGhVek0yY3AybTdhL2owLzQ1Qm5SRGFFb3lueHNBYm1uMkVFYXhncHJieXJP?=
 =?utf-8?Q?wpN8K2zBQdI7Rv+Mn+?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fe69c7e6-363c-4f7f-a54b-08df5683cad9
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB7091.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 06:06:55.5619 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dZXAiOAALLX+/UpAZFeLmWIF506TlwaxNeid3pk2OR3P6UXHZbCvvWom8+xFBkMF
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB7065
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 10-Dec-26 11:07 AM, Mario Limonciello wrote:
> 
> 
> On 12/9/26 11:28 PM, Lazar, Lijo wrote:
>>
>>
>> On 10-Dec-26 2:15 AM, Mario Limonciello wrote:
>>> Userspace has no generic way to tell whether a DRM device is a
>>> discrete or an integrated GPU.  A sysfs file can be read directly by
>>> scripts and udev rules, while an IOCTL needs a program to open the
>>> device and issue it.
>>>
>>> Add a gpu_type enum to struct drm_device that drivers can set before
>>> registering the device, and expose it as a read-only gpu_type file on
>>> the card and render nodes.  It reads "integrated" or "discrete".
>>>
>>> The file is only present when a driver sets the type, so a driver that
>>> has not been converted does not report a wrong answer.
>>>
>>> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
>>> ---
>>>   Documentation/ABI/testing/sysfs-class-drm |  9 ++++++++
>>>   drivers/gpu/drm/drm_sysfs.c               | 38 ++++++++++++++++++++ 
>>> + ++++++++++
>>>   include/drm/drm_device.h                  | 25 ++++++++++++++++++++
>>>   3 files changed, 72 insertions(+)
>>>
>>> diff --git a/Documentation/ABI/testing/sysfs-class-drm b/ 
>>> Documentation/ABI/testing/sysfs-class-drm
>>> index d23fed5e29a74..fc28b32357293 100644
>>> --- a/Documentation/ABI/testing/sysfs-class-drm
>>> +++ b/Documentation/ABI/testing/sysfs-class-drm
>>> @@ -6,3 +6,12 @@ Description:
>>>           used to display the boot sequence.  If a display connected to
>>>           the device was used to display the boot sequence the file will
>>>           be present and contain "1".
>>> +
>>> +What:        /sys/class/drm/.../gpu_type
>>
>> Can this be made as a generic dev_type?
>>
>> Thanks,
>> Lijo
>>
> 
> Yeah of course.  Where are you going with this?  I wonder is the enum 
> sufficient enough when making this generic?

I thought accel type (+ any variants) could use the same.

Thanks,
Lijo

> 
>>> +Date:        December 2026
>>> +Contact:    Linux DRI developers <dri-devel@vger.kernel.org>
>>> +Description:
>>> +        This file indicates whether the device is an integrated or a
>>> +        discrete GPU.  It contains "integrated" or "discrete".  The
>>> +        file is not present if the driver does not report the GPU
>>> +        type.
>>> diff --git a/drivers/gpu/drm/drm_sysfs.c b/drivers/gpu/drm/drm_sysfs.c
>>> index 7b16d32b6ff65..5307c251981ba 100644
>>> --- a/drivers/gpu/drm/drm_sysfs.c
>>> +++ b/drivers/gpu/drm/drm_sysfs.c
>>> @@ -543,8 +543,46 @@ static const struct attribute_group 
>>> display_attr_group = {
>>>       .is_visible = boot_display_visible,
>>>   };
>>> +static ssize_t gpu_type_show(struct device *dev, struct 
>>> device_attribute *attr,
>>> +                 char *buf)
>>> +{
>>> +    struct drm_minor *minor = dev_get_drvdata(dev);
>>> +
>>> +    switch (minor->dev->gpu_type) {
>>> +    case DRM_GPU_INTEGRATED:
>>> +        return sysfs_emit(buf, "integrated\n");
>>> +    case DRM_GPU_DISCRETE:
>>> +        return sysfs_emit(buf, "discrete\n");
>>> +    default:
>>> +        return -ENODEV;
>>> +    }
>>> +}
>>> +static DEVICE_ATTR_RO(gpu_type);
>>> +
>>> +static struct attribute *gpu_type_attrs[] = {
>>> +    &dev_attr_gpu_type.attr,
>>> +    NULL
>>> +};
>>> +
>>> +static umode_t gpu_type_visible(struct kobject *kobj, struct 
>>> attribute *a,
>>> +                int n)
>>> +{
>>> +    struct drm_minor *minor = dev_get_drvdata(kobj_to_dev(kobj));
>>> +
>>> +    if (minor->dev->gpu_type == DRM_GPU_UNKNOWN)
>>> +        return 0;
>>> +
>>> +    return a->mode;
>>> +}
>>> +
>>> +static const struct attribute_group gpu_type_attr_group = {
>>> +    .attrs = gpu_type_attrs,
>>> +    .is_visible = gpu_type_visible,
>>> +};
>>> +
>>>   static const struct attribute_group *card_dev_groups[] = {
>>>       &display_attr_group,
>>> +    &gpu_type_attr_group,
>>>       NULL
>>>   };
>>> diff --git a/include/drm/drm_device.h b/include/drm/drm_device.h
>>> index 75f030d027ee4..bae2acfd51d4f 100644
>>> --- a/include/drm/drm_device.h
>>> +++ b/include/drm/drm_device.h
>>> @@ -67,6 +67,21 @@ enum switch_power_state {
>>>       DRM_SWITCH_POWER_DYNAMIC_OFF = 3,
>>>   };
>>> +/**
>>> + * enum drm_gpu_type - kind of GPU a &drm_device drives
>>> + */
>>> +enum drm_gpu_type {
>>> +    /** @DRM_GPU_UNKNOWN: The driver does not report the GPU type. */
>>> +    DRM_GPU_UNKNOWN = 0,
>>> +    /**
>>> +     * @DRM_GPU_INTEGRATED: An integrated GPU, for example an APU or 
>>> SoC
>>> +     * GPU sharing system memory.
>>> +     */
>>> +    DRM_GPU_INTEGRATED,
>>> +    /** @DRM_GPU_DISCRETE: A discrete GPU. */
>>> +    DRM_GPU_DISCRETE,
>>> +};
>>> +
>>>   /**
>>>    * struct drm_device - DRM device structure
>>>    *
>>> @@ -105,6 +120,16 @@ struct drm_device {
>>>        */
>>>       struct device *dma_dev;
>>> +    /**
>>> +     * @gpu_type:
>>> +     *
>>> +     * Whether the device is a discrete or an integrated GPU. 
>>> Drivers that
>>> +     * know should set this before calling drm_dev_register(). It is
>>> +     * exposed to userspace through the "gpu_type" sysfs attribute, 
>>> which
>>> +     * is hidden while this is %DRM_GPU_UNKNOWN.
>>> +     */
>>> +    enum drm_gpu_type gpu_type;
>>> +
>>>       /**
>>>        * @managed:
>>>        *
>>>
>>
> 

