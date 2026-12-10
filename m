Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5A9606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 14:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kbqMW7E5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D668E112B60;
	Thu, 10 Dec 2026 14:26:12 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013062.outbound.protection.outlook.com
 [40.93.196.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 56B20112B4F;
 Thu, 10 Dec 2026 14:26:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h36quyjIa1O5pYyDUSGA62dXIAiJMlNeIVsfRchjgzIL5X+3Vk41tPj02nfqLEdoFD38jAh//56HUm/IPWGbSFqfHc1Y+EzWJzGwI6y6QNd71HE/1JUgCRZrSDcBSLA1cfC72zW8nqJobAL2M/WJuPEyV+hGKW2D8VTHt2Jw341k0uu9oDXvAwODLB132hQhym4rCdcVDdQkXLExVmsOKwWQmj8Nh1BboQlKssiFh76NRS/CQEY/nRsIj98OaPHWvlbxBTbM0BWkT5xWBcCtwsXje304QFp17roOX9ZkYFSAN3T44MeA+Vt8/9FKxgVol3N8IjbB3rqp4ET/fNUg2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q3T//9aRPtCU3eoP64jLcglnjB2UBOohpj3tflmIqME=;
 b=t5S2WL/51/QEhs7tVMZ9yybS4z2bIdx+gZRBmU7tJx5RGnMM0gKix1JMzYca7Ktlf2GMw8fXEaFnwSRU/ZCeJWWM5GN+ksTVHQfz2dmd7x1LL2PZg6lH6ZdRZJRu4bDnfAtW3f9wPddEBEjm9tG0m2agMRB2T66w8f8OoAmzVOKlwJTF2yz+EVZLd+C8oV3cbwSVNe/zY+jSbdoj7lMs+Oqi6UMeo63IBBAVDAU3Voxi86TDWNM9XmrfhJ4Ztwk3pLm8bFH+DGoexNOesz5isn7SoJCFRw6z42Ph57MkF8pK5vwb0lTwffFhKy59pEwg/qhqz4/TH3HVhxgLt3FvYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q3T//9aRPtCU3eoP64jLcglnjB2UBOohpj3tflmIqME=;
 b=kbqMW7E5ltnGkeAGlCDm2sbMD7wVfdDSm8kr0L2BzgY46YSw8WB/Rn6ALHdZx/d+14D9TzDjYNSCMEm3hHzXMhSRKj8Vdo+xWqm4PdrlZZDss/N4uKegf2vrI5niO8iP7SsH98MTNe2DCfgXS16ZrbsgiFlzeyaDst2xumX0UgE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 SA3PR12MB8761.namprd12.prod.outlook.com (2603:10b6:806:312::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 14:25:51 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 14:25:46 +0000
Message-ID: <1edd47f1-2d0c-4905-afd3-04c518d64d67@amd.com>
Date: Thu, 10 Dec 2026 08:25:43 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/6] drm/sysfs: add a gpu_type attribute
Content-Language: en-US
To: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 "Lazar, Lijo" <lijo.lazar@amd.com>, Alex Deucher
 <alexander.deucher@amd.com>, =?UTF-8?Q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>, Danilo Krummrich <dakr@kernel.org>,
 David Airlie <airlied@gmail.com>, Jani Nikula <jani.nikula@linux.intel.com>,
 Lyude Paul <lyude@redhat.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Mario Limonciello <superm1@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>, Maxime Ripard <mripard@kernel.org>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Simona Vetter <simona@ffwll.ch>,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Tvrtko Ursulin <tursulin@ursulin.net>
Cc: amd-gfx@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, nouveau@lists.freedesktop.org
References: <20261209-amd-staging-drm-next-v2-0-8d301401c16b@amd.com>
 <20261209-amd-staging-drm-next-v2-1-8d301401c16b@amd.com>
 <6e446e3e-1cde-4121-a6f2-2582b00b94ec@amd.com>
 <27e4d10c-992d-4c61-b690-b46d9d44269a@kernel.org>
 <06304278-540e-4326-8475-0fa0ecb51ef2@amd.com>
 <179691164619.136079.9426672205250245524@jlahtine-mobl>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <179691164619.136079.9426672205250245524@jlahtine-mobl>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CH2PR07CA0049.namprd07.prod.outlook.com
 (2603:10b6:610:5b::23) To DM4PR12MB5867.namprd12.prod.outlook.com
 (2603:10b6:8:66::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|SA3PR12MB8761:EE_
X-MS-Office365-Filtering-Correlation-Id: ca8c2840-9baf-4dd1-ff79-08df56c97ae0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|7416014|22082099003|921020|18002099003|10067099003|261022105027099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: SqrktObmKZdV985aA7NIycH7UH2SQp8PNLRvxKubQ1L7J+CpgW/ugYrOab3MEGbGlUlkuZhmWXuaf9ksZxILKDeH+ONEku0jWc9WFtK384sinE0BElplhiFGsKaDRXTk2HzHztUH6jiNMQ+7TTZHrOzxRABqqHd3jd9QutR2e8LVZpDdlGy6cvOUoZ6BNIOm+rhS//H5ki9RFCaScky2DAgj5ZQHdEdVa5bOk06ey3/y+rg1F3ZqXFFpAs/RzOQo7yIsG0Q1YB8T1+NSywQCjcWLFWiMSE4T+SULSIVN5hJI4sdvSBqP3VmiL+NC2nN88EUSuGKw9XZYxEtClFNzzK/g1aF0StMPBeXjxM7FjKGSpo/iXP0oBhDbTnsfzk0pWqy65XT3cJOvnxSmAKzTVnUCU4KZphRZiySDPrFDXL6VXhjtYLIRSia+0GKakHC1oGgoRwEdKtgAysaaladhOTkY7mYAEk8arPufzbdsciKgLJciRoAdRQmFr/KMaUVoSrXVnVzClyCKQLvn2uctZBFbq22PjDSbr3tNOeldjvZkM4BulKkjAo3C3eznBRAL94DHlX41McPpRiQH5TNKMOFEdauM8Pdf7jIBTzijT1CwY7z5eJd8EHtAg7rNZBiDQUn9I1bjwlhQNgMzmJFcKwN05OVU0BtzmMG17AVErtnKvx2j2bSOF5DkevwtrTLQFdj2cZsGHYLg+J8dVEa7nA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5867.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(22082099003)(921020)(18002099003)(10067099003)(261022105027099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Qk03SmNydm8rSWNjc0xCS0gxdW9paGozSjdOZ3pETWx3MkdTZHMvcDcvOUZB?=
 =?utf-8?B?RThJcXdvdDQ5eW1QWjRRcDBCYWw3SE9Mc0NWQUlCbG5yNHpERWxnSGxybDFz?=
 =?utf-8?B?UnBFVVVvZlRRaDlCeDlyZlFPTU5jVGRFREdDVE5hL0dVdFlCY3JVTm83VUk4?=
 =?utf-8?B?aVZEZlVmbWJGVG82cGR2cGx5dC9sNlB3d0ZKMzlxQ3FJTXJ6b2kvM09kc1FB?=
 =?utf-8?B?UG9FMDZVVGRUVXQweDJNVmpLTGtIQ1pTMXZXTElyVmNCUVdyOW5YZ0E1NkZx?=
 =?utf-8?B?V1g4eFBUQ1VnRXNxYjNsLzJsc1JjcE5ieFduZjdiRVVaL0hYZ21PbncwUVdl?=
 =?utf-8?B?YnZYdlRyeWhmekJCbUg4cVJVdHlyRDg3SENwV2oyWm1YY0VNZHpMUDBBRDhR?=
 =?utf-8?B?OGhZYmJyL1hCYTBNRll3SjRJaTl2Z3RnQkFLbDFWNHRvaWFlZUVrdGpGZk9P?=
 =?utf-8?B?Q0JKRTNpWTFLa2tyWDJsSHpvcDhweHRnT0d1cWY4bm55SE1XcEc5MmV2aTg5?=
 =?utf-8?B?TWJkOEpjR3BGaEQ5SExtUlpTZ3draVlIcnZJdGQ4WHJQaWNFcXlOQ2ZXLy9N?=
 =?utf-8?B?ZGVzbVNkWWJ4QVYzWXdnb0V5MDk4K25ZWHRVK2pSU1hXMWNPUDhaNS8xSmZa?=
 =?utf-8?B?dW9wTnY4bmJmcHVGOGU5M0RNQTRCL2h1b0RuVlNHeE9uM29hOFJpY1BOS1c1?=
 =?utf-8?B?KzQzNVNnWDJwN0VJTlN1aDduaE9lUXB4dlhEV1V1Y01seVc5VHNYdDQ1a1Ru?=
 =?utf-8?B?OWpvRkFVNGdnaWduY2FEc2NuNjZhanpYeWZqZFA2dTE1azhuR1NGWjRmaWp1?=
 =?utf-8?B?c0pYRGhuQmZDWHdscWFWdXJyN3huUUxEWldyYXBrNmIyU3lReXVmL1A4MVYz?=
 =?utf-8?B?N2hDUTgzYk81akxPZ292QTFoUW5GSG9wVHJXN1RaQ2oxMG9pZCttaUFzYitt?=
 =?utf-8?B?UXQ4YlRnQUQ0djhpL0EyWUo4ejBYRWF2SlA3WDFJMEdZaC9TeUJlcExFZEpl?=
 =?utf-8?B?b0JmMW5GSjZoVGxtbldmbzVabFlBYTc1NWhkZ2k2RDJWNTBFYW93aU1sOWFM?=
 =?utf-8?B?a3YyeWw2N2JObFY5SmVZNTJzclllZXpXVWVtcFhSNC9XVlM3T3luN0lHZFky?=
 =?utf-8?B?UHkxdW9HVTlmSkxTTm5TU0JRRXZFZk1pTGhveG9GZDBNL3FYZHBKcVVCSGJM?=
 =?utf-8?B?SUdhTUVyVTF2Q2NLWEZBU21TR3prQkNQcHN4ZUF4TE1CZmtVV1laWk8vVFpI?=
 =?utf-8?B?d0JzakFFRE5ZTTVGa0xtdzRnS2ZvaHNGRnd1dkprcU9PbnNwcGFKZ3NHTnFN?=
 =?utf-8?B?Vkk1OEpvWEM4ZURsRzJRZnpqWENuRHZoc1BBd2J6a1RYN0JmMXdtM251S2sz?=
 =?utf-8?B?Qll6U2I5dzh2QVJSKzN4Vm1lY25MeDhPRERFTGZiWEEwRkVnZUR1YjZMU3kw?=
 =?utf-8?B?RmdiZURpYlRsa2VRc2h0NUY2NFAxMnNJQWYwWEJUNjBGK1BEM2JESFh2VDJj?=
 =?utf-8?B?OUhuWDJ4YWE2VUZoc0cvOXBQbDJURXBjOGM2SUNBU2cwNmwxaHl6cm0rbk10?=
 =?utf-8?B?NmJyNUlQcFZpUlNvWkRaRUNWQk1qOUxONUorU0lLQnBUeHh0aVhPdVgvdlRF?=
 =?utf-8?B?a1VtdmlsYkNGRC9oV0NTQ0g0RHJxeDdoYjBSVlJnTitLYXVLaENPZXJKRWhG?=
 =?utf-8?B?N3orM25MVmplVWZIQWxxM2g0ZldrUnNRMGF6bnVRdkJCaGI5ekVNc3ppcmhw?=
 =?utf-8?B?NnpoWkF5QU9ybktnUXgyZURFTWlDUEM3RFNzYi93UHNubUtxaURlYlRkUGl6?=
 =?utf-8?B?a0lWMDVpOFpsWVRxN0ZqaVFQRkVkTXVKS3FseXdjOFVVR25vT0RmL3dUbisw?=
 =?utf-8?B?MityeEJDY0VJcVpGTkxKVjNlWS92VG40enVXR25ZQTAzQXFVNDhyQzF5OWJV?=
 =?utf-8?B?cGlmZndOVklaTlFsVzg3RE1Iei9JNlFaNXcrbVl0YXdlRDF4aW1EWFg1WXdE?=
 =?utf-8?B?MWNCT2NQZFpaREc1UTRPYk40SDh3ZXIwSVdIcld2N05ib0JhdXpNZGJBT0lv?=
 =?utf-8?B?cUxwSDR5UzZsTXl1N05SYzQ2cVdNSENNdE5aUmwwM0pHYkVmMjREVTltY0hU?=
 =?utf-8?B?K0xBQml0alBRQUxTaWwwS21sM2tlVlpZZVBEWitUTVB4TVN6MVdrL0V6ZGdZ?=
 =?utf-8?B?Vm5VMXIwdnBnVm9xN3NWWm9JWmpTaTlMMXUvKzB0RmVVSEhmYXlETG9jdWdh?=
 =?utf-8?B?QmFiZ1llVFQrV0d5a1NhT2oxRnBCcVFsNUNpWFBSSWJmdE92U29kcFNMcEZx?=
 =?utf-8?B?cGd0c084aHlLaEJoOVlUczM5V0RrbjVWZFF5K29EeVJrc3JHZDFiZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ca8c2840-9baf-4dd1-ff79-08df56c97ae0
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:25:46.2652 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qPYrZ1zMP+mXwUPa+0BdGKN/hPaYjjBAyOjjafKujW/hB9tVoAOlKdZdfDG5nhF2hHA2EaSeSomiHoR73Pj7JQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB8761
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



On 12/10/26 08:07, Joonas Lahtinen wrote:
> Quoting Lazar, Lijo (2026-12-10 08:06:45)
>>
>>
>> On 10-Dec-26 11:07 AM, Mario Limonciello wrote:
>>>
>>>
>>> On 12/9/26 11:28 PM, Lazar, Lijo wrote:
>>>>
>>>>
>>>> On 10-Dec-26 2:15 AM, Mario Limonciello wrote:
>>>>> Userspace has no generic way to tell whether a DRM device is a
>>>>> discrete or an integrated GPU.  A sysfs file can be read directly by
>>>>> scripts and udev rules, while an IOCTL needs a program to open the
>>>>> device and issue it.
>>>>>
>>>>> Add a gpu_type enum to struct drm_device that drivers can set before
>>>>> registering the device, and expose it as a read-only gpu_type file on
>>>>> the card and render nodes.  It reads "integrated" or "discrete".
>>>>>
>>>>> The file is only present when a driver sets the type, so a driver that
>>>>> has not been converted does not report a wrong answer.
>>>>>
>>>>> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
>>>>> ---
>>>>>    Documentation/ABI/testing/sysfs-class-drm |  9 ++++++++
>>>>>    drivers/gpu/drm/drm_sysfs.c               | 38 ++++++++++++++++++++
>>>>> + ++++++++++
>>>>>    include/drm/drm_device.h                  | 25 ++++++++++++++++++++
>>>>>    3 files changed, 72 insertions(+)
>>>>>
>>>>> diff --git a/Documentation/ABI/testing/sysfs-class-drm b/
>>>>> Documentation/ABI/testing/sysfs-class-drm
>>>>> index d23fed5e29a74..fc28b32357293 100644
>>>>> --- a/Documentation/ABI/testing/sysfs-class-drm
>>>>> +++ b/Documentation/ABI/testing/sysfs-class-drm
>>>>> @@ -6,3 +6,12 @@ Description:
>>>>>            used to display the boot sequence.  If a display connected to
>>>>>            the device was used to display the boot sequence the file will
>>>>>            be present and contain "1".
>>>>> +
>>>>> +What:        /sys/class/drm/.../gpu_type
>>>>
>>>> Can this be made as a generic dev_type?
>>>>
>>>> Thanks,
>>>> Lijo
>>>>
>>>
>>> Yeah of course.  Where are you going with this?  I wonder is the enum
>>> sufficient enough when making this generic?
>>
>> I thought accel type (+ any variants) could use the same.
> 
> dev_type with "iGPU" or "dGPU" returns for integrated and discrete
> GPUs respectively might make this easier to consume, indeed.
> 

As we have other types of accelerators besides GPUs, I'm cautious to use 
GPU in the name.

That's why I intentionally picked 'integrated' and 'discrete'.
