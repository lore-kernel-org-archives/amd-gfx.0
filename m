Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B293C606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 17:56:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yzN5kWLE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1FF7A10E9D7;
	Fri, 11 Dec 2026 17:56:23 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012071.outbound.protection.outlook.com [52.101.53.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB72D10EA01;
 Fri, 11 Dec 2026 17:56:16 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AF1NcePq4Ke3FKz4LlDVxaKjDBjaRR/T04NpdsfxGAzPw1wFCrl3aHJ8XlwSaKfBIUaZCpQK2XDIb2EKvQUtzAmQn14fhYCq5/k+3RTpzoNkB8l40mcMaeufsDt88JMgXHbI0M16jLv7rEIr4ZVBKojIZpijpiwlTB7YcpflpMKeV9EtwK5HurvMnwjqhYY8bqxe3S+XMbkAFtmDSNMGpoUlXf+0+n6kc9pDTDoNg5MfCIsNcRt6pM8erXyFiL4TtGRauDlxHKEhOqELZJQDdu+O3zjoiL1UZLZ8NBA3qlcUMTaVGHJkBwLeNNjDSzjoKY6/1C/548H11Lf4IPQpKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Vzix0txsnFBL8OE61JZ0jLFJET0cpiaTvhuQWJY8+lE=;
 b=iR/yLlWtyq7ylhQu0o600Yl7Q+RrSckk4nA6uNfwnKA1LQCRogL/992qzs+9RK23SfQ0EkR51N/vbAMxu0sneVLOGhcqTivN+Ob00SdXMOBfaMIgFk7Uaz7KwXdI3yl5v5Z4bCYSTCHkpEm+9dt+ilDEhbsW6CIY9kHHlO58HhW7b+/K4zJmfitHV8GAfgvYE8Tbe/lMo0PCU1kdGre0EcSXvrSYca1R5N4C/73f+AKUji9iDr1Fhjutkck1kH8CTF+T8Pi7+EJtw7RomUAE725B4Or9wZsTsotjLh9HxRUp4MDK3o9SjU93Un3y2IW74LUJSNgn776PVOaMRICQAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Vzix0txsnFBL8OE61JZ0jLFJET0cpiaTvhuQWJY8+lE=;
 b=yzN5kWLE4aKSUYoojVIHjF9/5f+W0EqFnqkVTKsOmQHOjgp9DiqgYDTIxyB9+uga/WJURyLwRV3yxFIVf4wsBW6IQNuxD/GIDu54f2k7eSePqYWqc/v75jQ2rGxJYjY/O/JBAEMOToHhCUgbmoUG4JabfRyQIbY2hZTe4EP3eJA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5852.namprd12.prod.outlook.com (2603:10b6:208:397::21)
 by CY8PR12MB7539.namprd12.prod.outlook.com (2603:10b6:930:96::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 17:56:11 +0000
Received: from BL1PR12MB5852.namprd12.prod.outlook.com
 ([fe80::411e:64fb:ad4c:b41b]) by BL1PR12MB5852.namprd12.prod.outlook.com
 ([fe80::411e:64fb:ad4c:b41b%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 17:56:11 +0000
Message-ID: <b9908881-b3cc-4204-a3da-abe859711fa4@amd.com>
Date: Fri, 11 Dec 2026 11:56:07 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/6] drm/sysfs: add a gpu_type attribute
Content-Language: en-US
To: Alex Deucher <alexdeucher@gmail.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Cc: "Lazar, Lijo" <lijo.lazar@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Danilo Krummrich <dakr@kernel.org>, David Airlie <airlied@gmail.com>,
 Jani Nikula <jani.nikula@linux.intel.com>, Lyude Paul <lyude@redhat.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Mario Limonciello <superm1@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>, Maxime Ripard <mripard@kernel.org>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Simona Vetter <simona@ffwll.ch>,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Tvrtko Ursulin <tursulin@ursulin.net>, amd-gfx@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 nouveau@lists.freedesktop.org
References: <20261209-amd-staging-drm-next-v2-0-8d301401c16b@amd.com>
 <20261209-amd-staging-drm-next-v2-1-8d301401c16b@amd.com>
 <6e446e3e-1cde-4121-a6f2-2582b00b94ec@amd.com>
 <27e4d10c-992d-4c61-b690-b46d9d44269a@kernel.org>
 <06304278-540e-4326-8475-0fa0ecb51ef2@amd.com>
 <179691164619.136079.9426672205250245524@jlahtine-mobl>
 <1edd47f1-2d0c-4905-afd3-04c518d64d67@amd.com>
 <179697451416.14906.4974993424935964073@jlahtine-mobl>
 <CADnq5_Pdj1Drw_r3==SRQmdig4BsZfS+Ax+rW+RTQgvmwE9hng@mail.gmail.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <CADnq5_Pdj1Drw_r3==SRQmdig4BsZfS+Ax+rW+RTQgvmwE9hng@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SA0PR12CA0023.namprd12.prod.outlook.com
 (2603:10b6:806:6f::28) To BL1PR12MB5852.namprd12.prod.outlook.com
 (2603:10b6:208:397::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL1PR12MB5852:EE_|CY8PR12MB7539:EE_
X-MS-Office365-Filtering-Correlation-Id: 6626ffd0-6cc7-43fc-9f80-08df57b00a66
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|7416014|376014|4143699003|11063799006|56012099006|6133799003|18002099003|22082099003|261022105027099003|261102123227099003|261021121427099003|261026140227099003|10067099003|261009223027099003|261022075727099003|261028144727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: E+u3MmrJnosqgbozQCKEC6qpmRiPUJDnYE3NsjQWbwwco0nxN2xAqaI05X8UQXoNHNO6IhHrFiIiCK7QQMPnxez2coWWEH1gTu1O4fUumG6i17ZhMHkUy7XOyeyuRaOBAwcR5tHTGVhIMEmss4p+kPD4+8n0KfBPHd6t0Q/G4X/GwWRrA89gCYcJAfC9XB0sZluQK37yZh4KD3hhfBS3syIJOwLMfCZBNaHl9/SKsTpylt5lX5RXEGdGNJYfbQU4UmgjGLfdrvPOUc0inld9C5BvYaPg1dOTXBvlT8CqvLNqKtIiQHi5BXQy2W8ECAb2hdGE02pPaICWJiqTGB53XMRknstehGj7wJ0lC+k3OuI+5eYVozFmgIkx86AA6HlcxdP+JM7oQUPKnA5UmZ4MtEdmWRbYKXNt5/msFc3UwzwZCcnBViRGDgfG2ZAInRi/1KeEAu9DtSfglRZvtI71UKcG+DuR7ez20ZReGQvT7b78O58C4gi3FpsxbZsKZxJtkMbhxlL5UbulF5UoCRVUjm7JjaVzEpi9mUjR5+YGAKqAK41HHir87kn1QcL7U6dODzXBCnGgFm/r/3uJVCgLdCheFhKr85SKe2LAMKHvxVFo5tJNgR3CIm9HuTecWU25nckBt/rb+U9/abO/MOaxASY1WmXXWdF0M1eqJJbYMI4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BL1PR12MB5852.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(4143699003)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261022105027099003)(261102123227099003)(261021121427099003)(261026140227099003)(10067099003)(261009223027099003)(261022075727099003)(261028144727099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SWNsYzFwMms3cnVQRmRPYzdaZ056eEJhUFJrYzE5Vzh2YVpiVVBva2tUSlIy?=
 =?utf-8?B?bktmNXBvaThDTzVVMXNRUDFtWm42cUE3L3BWb3pXQzRCMnpPUHBBSWdLSXdy?=
 =?utf-8?B?QTJwQkk2Tnl3dFhGcWtNR0wyUHZ2V3RlWUZHRmhTZStBc0dLZDQ0bnJ1TDE1?=
 =?utf-8?B?MHh6azdDc25kNTNGbnVLS2VtZFZXd2pjSVhFZnQ3dFFpa2s4amx6Ujl2K0ZX?=
 =?utf-8?B?YkxMVm5xU2pJeTJlQklicHB1VDdTWWZGRW1FdGlvd0h4b1M2ak42ZWZNVnIx?=
 =?utf-8?B?TE5GdEhySW9IY2tLbHViTE4vSDJNdEUxZFBRWHR0VmVOc0dJVXFoWEplVHp2?=
 =?utf-8?B?Zko0ZHVTRVVNNDM5Z0dsSmhKRFR4cGUyQVhsalVDSmtacUxUQ3JTcXdzeUdt?=
 =?utf-8?B?MnVGVXZMRVUyTXJsL3VQNWZZQVQzZWVDcEx2N3BXOHlDbXVIVGU3aytOdkc2?=
 =?utf-8?B?ZXNaTHVSWlo0eEgyc0M3RnIxelJuY3RkUlR5ZWlMcEhiemxzSE8wZndGZHJY?=
 =?utf-8?B?bTEzUWVPZXhRL2U1NWREUkpVZmxvY09YSjB1Q0FUU0JNbEtvK0d6TnJCNTVT?=
 =?utf-8?B?VkNGMzl2Vi84MjhpdUpnY3hCbzF5S1FOdlFObFpTSWd3UFNmWXF5UE5RRk9F?=
 =?utf-8?B?dUN2T1ZVdHY3Rzh4bHVUNDk5bmVLUVQxaXNHaUVjZGU0U2NTdXV5VHlCZW9s?=
 =?utf-8?B?RmhDdTRQWm1yVmtwQ3UycHhLL3JTRG9RQVgzUlc5SXhMNzc5R1FOamZDdHNT?=
 =?utf-8?B?STI0QVlXNzU5UHJTYjhOS0J2Y1o0WHJTRGt6VzFZNkxwU3pOc3dseHdRNm5n?=
 =?utf-8?B?R1dmMDU0VUJmYU5xOHhJZTJrQnZrZzJSRVZrVzdlVEpSR2FjYzdFTUR6NThu?=
 =?utf-8?B?R3lhTUIrRmJrUW0xMzJZdTdtakt3MEU5NXNucEJSbkJISkNjWGp2ZzcrVDBi?=
 =?utf-8?B?alViTlN4RndVSThRR2F0VmhzLzBNbWhicWI0VFJpTmJyT2c4d0lIbzVueTIw?=
 =?utf-8?B?Zy91RzlXZ0FtK3F4MnVSZkRBODhkUTFIUTBkYU9MTDZZZHN3L29BbXhsOVpY?=
 =?utf-8?B?YjBmN1NIRlFlOUoyd3lqYVVjVVBaREZPVCtocno0VWErelExZDA0WDVxdis1?=
 =?utf-8?B?aTExZGVHeDhaZUpEaENWc0phdytPMmxiWXRwZjhXVDNkWnZLMHlPUEJuQmNQ?=
 =?utf-8?B?bnAxMDBJRS95NS8vT2hVdndodkl6a1pCLzg5eGx4aEZyQVNyNGRNeXMrUDRr?=
 =?utf-8?B?Z21LVkRqSW1SVnBmVWl1WEhreWNpbnlMMjRoVmdEZEhEWnZ3UHkyYnRhL3l6?=
 =?utf-8?B?akJQVUd0aHdsUHAvcHRoVHFZZ0M0Y0xKeGdCUHlodERDNkNDOWdraU1YaDZ4?=
 =?utf-8?B?QWFwVVAwWUhFZ2U5UFZWWTNNZ1lLNEdTUC83RXdsL0dIZHJ5UFlKcjZVdGZE?=
 =?utf-8?B?M2cycTkxdzg4MEJGRmUreExTOEhNNHNRRExhU3ZQSXlDNm5wcG5EUEJYL28r?=
 =?utf-8?B?aXVHVTV1T3FpcEg3eXBuSzJzS0FPZlBDMldVSDNXb3VRRnJyLy96cEhHQWxw?=
 =?utf-8?B?NTJvR2RGVG54S1RJclhva21pb3Mzc3JSeEVaVHV5VW9xUmlWNFNiemFBbG5y?=
 =?utf-8?B?Q3pKdFdBMW9DKzZ3MFlyR3BKU0NDQTVjVnFyMFlDbEEvV2xBYU1iZ0N3YVZs?=
 =?utf-8?B?R0dNOExtcFJNUnA4WEhscUc1UGQyL2VDS0lzcjhrYTdQa0tpdy9MbjU0Yjhk?=
 =?utf-8?B?Wm5pQ1R3cWNaMUo3VGFkNHFMYVFCcXFLZWwwR2Nkb2ZORGU4ZWdPYk1zY0c4?=
 =?utf-8?B?V0I0djU3eCtpSEVSZ0pjVzhCN1hWWmMxNzZCVnF0YmgwWEZQb0gxOTU4Ulkx?=
 =?utf-8?B?L2pLNkZ4UmJwSTUxanRNbm5yUHFPZ2plTDl5VCsvSDJwR1AwNVcxNWhXbFNL?=
 =?utf-8?B?clRSZ2tYWUtZZzV0QTRHRHlnSnV1cHQ0Zno4ODlsS0RZNW93aUE2NHdMbXFr?=
 =?utf-8?B?Wm1WM21BNXVYYUlGQ1Eyd0laeTYzc3NHMmlteEZYcHlMS042WjRPNkZMampV?=
 =?utf-8?B?WVhPSmVReU5uMTZhMTdsZG5rM3F1Wldranh0NDhjVVFkOTZZV2k4am9aU2E4?=
 =?utf-8?B?NWU3OG0vdjZsTWlXVDJ0WDJPSDZrOTNwb21FbjFaZlo4K3FkVHhVSDR2eDd4?=
 =?utf-8?B?ckRYYm44RFVMUDZOcXc0SE5BZVZCK2FBRjJyb0hEYmJhcTd6NWRpNkc1aDlG?=
 =?utf-8?B?UTR2T3g1eThuSkY1cisxdlYxM0FTYlFSYkxwc21KRzUzYUFqeDZNU2prRFJN?=
 =?utf-8?B?UXBNNHNka0IvZm5pdDVyUzZRL0tNR1owRWtMRXUwYzBJRklGcjI2dz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6626ffd0-6cc7-43fc-9f80-08df57b00a66
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5852.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 17:56:11.2839 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tki+BlsqTXAkNSEietrEDwkVFfswqYDabMaHoxRWC+t0kRnK6X69Zs0GeMg9swvA9BMUbTOPV7DxexlRoaaOmg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7539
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



On 12/11/26 08:24, Alex Deucher wrote:
> On Fri, Dec 11, 2026 at 2:51 AM Joonas Lahtinen
> <joonas.lahtinen@linux.intel.com> wrote:
>>
>> Quoting Mario Limonciello (2026-12-10 16:25:43)
>>>
>>>
>>> On 12/10/26 08:07, Joonas Lahtinen wrote:
>>>> Quoting Lazar, Lijo (2026-12-10 08:06:45)
>>>>>
>>>>>
>>>>> On 10-Dec-26 11:07 AM, Mario Limonciello wrote:
>>>>>>
>>>>>>
>>>>>> On 12/9/26 11:28 PM, Lazar, Lijo wrote:
>>>>>>>
>>>>>>>
>>>>>>> On 10-Dec-26 2:15 AM, Mario Limonciello wrote:
>>>>>>>> Userspace has no generic way to tell whether a DRM device is a
>>>>>>>> discrete or an integrated GPU.  A sysfs file can be read directly by
>>>>>>>> scripts and udev rules, while an IOCTL needs a program to open the
>>>>>>>> device and issue it.
>>>>>>>>
>>>>>>>> Add a gpu_type enum to struct drm_device that drivers can set before
>>>>>>>> registering the device, and expose it as a read-only gpu_type file on
>>>>>>>> the card and render nodes.  It reads "integrated" or "discrete".
>>>>>>>>
>>>>>>>> The file is only present when a driver sets the type, so a driver that
>>>>>>>> has not been converted does not report a wrong answer.
>>>>>>>>
>>>>>>>> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
>>>>>>>> ---
>>>>>>>>     Documentation/ABI/testing/sysfs-class-drm |  9 ++++++++
>>>>>>>>     drivers/gpu/drm/drm_sysfs.c               | 38 ++++++++++++++++++++
>>>>>>>> + ++++++++++
>>>>>>>>     include/drm/drm_device.h                  | 25 ++++++++++++++++++++
>>>>>>>>     3 files changed, 72 insertions(+)
>>>>>>>>
>>>>>>>> diff --git a/Documentation/ABI/testing/sysfs-class-drm b/
>>>>>>>> Documentation/ABI/testing/sysfs-class-drm
>>>>>>>> index d23fed5e29a74..fc28b32357293 100644
>>>>>>>> --- a/Documentation/ABI/testing/sysfs-class-drm
>>>>>>>> +++ b/Documentation/ABI/testing/sysfs-class-drm
>>>>>>>> @@ -6,3 +6,12 @@ Description:
>>>>>>>>             used to display the boot sequence.  If a display connected to
>>>>>>>>             the device was used to display the boot sequence the file will
>>>>>>>>             be present and contain "1".
>>>>>>>> +
>>>>>>>> +What:        /sys/class/drm/.../gpu_type
>>>>>>>
>>>>>>> Can this be made as a generic dev_type?
>>>>>>>
>>>>>>> Thanks,
>>>>>>> Lijo
>>>>>>>
>>>>>>
>>>>>> Yeah of course.  Where are you going with this?  I wonder is the enum
>>>>>> sufficient enough when making this generic?
>>>>>
>>>>> I thought accel type (+ any variants) could use the same.
>>>>
>>>> dev_type with "iGPU" or "dGPU" returns for integrated and discrete
>>>> GPUs respectively might make this easier to consume, indeed.
>>>>
>>>
>>> As we have other types of accelerators besides GPUs, I'm cautious to use
>>> GPU in the name.
>>
>> But that'd be only returned for the GPU devices? I'd assume you would
>> then return "iNPU", "dTPU" or whatever for other class of devices.
>>
>>> That's why I intentionally picked 'integrated' and 'discrete'.
>>
>> I'm not sure the classification of integrated vs. discrete is that
>> clear cut outside of GPUs, or even within GPUs.
>>
>> Is it memory access over PCIe vs UMA? Is it presence of VRAM? What
>> about accelerator without UMA but no VRAM? Being on same SoC as CPU?
>>
>> If it's about UMA or not, then wouldn't it make more sense to call
>> it "is_uma" or something along those lines.
>>
> 
> Maybe instead of type, the attribute should be local_memory or
> dev_memory or something like that?  I think the presence of local
> memory is what we are trying to convey here?
> 
> Alex

Various people have had different reasons they want to know whether the 
GPU is integrated to the host SoC or not.  I don't really want to over 
index by saying one aspect of it (like local memory, or carveout, or 
dedicared memory).

For a generic interface I was hoping we could convey minimal amount of 
locality (integrated to host SoC or discrete from host SoC).  Then any 
inference from that could be product dependent.
