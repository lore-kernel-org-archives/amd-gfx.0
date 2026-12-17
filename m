Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B8E606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 12:17:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZvpXXjtH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D36E1112FA7;
	Thu, 17 Dec 2026 12:17:03 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010042.outbound.protection.outlook.com [52.101.85.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F851112FB8
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 12:16:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vHn3mNXDM87jazPpHJeMD+J8gk2F8tQwb35n9yWC/f5WeQNKg1fjiJKD+fAjwiyqc0e7FhOaP0BMLT0X0p8EgRfKtEhLZXy/TqtSQz7Jhvn+5+GtaeBuRgzVGjeevXTTiiybgyO6Q+bGfx3vwkItNAgOD7nk2Ai1A4CLjaQcbRdY4aKVBJYOraJOFmgH1xn42P8QFLSx+iRo/fgeapTsjsdmFvpYqlHJCALc8LgQXRw6ckx1Gf+ZfadYT1eSciyFfnri4CgT2xx2jEBLok8xUa6SdcwjtanVCTE5OprW5e7gY2TpDR1KI70XkpHzAsQnsD9Lzjr1l3CI1kvQbiGmgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TbK7FK3IpYPZvJFwOg1pitUHjLgUGWGQ8gY0+Hg2Izg=;
 b=p85ME7DFW5ouYmxCtGHGpgQHkDozgNjiiVuOqUida+UcqgkYFuhwEXgRWjq0ooTFtEq4M8YlzRsfuGFjEtVdznYsvU42GFhZvW6zeI4z2ZJji9mAS8gH5ENvTo12XsVHLF9Rovb+dLnSCQdOzSw1ApjpYsqQwvh4e0BmkAVC6VijAtlBFBfB1STvukxCyuzP0zRK/YJm3dJ1Wi8qmc1JKk5O4mCQDLGpze2H7HEReFMo9CStVjup5VZueXsHa/8qxbMStAnKgsIJChpBsc0XOukljTP2xml5EKKwwJ4txC6mKuv1+sWcyffPyI4x+341Fj0mYB93vS3e6jXROVGz+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TbK7FK3IpYPZvJFwOg1pitUHjLgUGWGQ8gY0+Hg2Izg=;
 b=ZvpXXjtHLyBPZFa2bN8pQcOq3rnj6NhRb//+G7tBexfTgRwziJB0wOUCaYNINMMkZGCrXrZn7BX9g01T/7xerLSXuQR4EzqGLg67ttgxciEqtCFyXlByuOYcZjtqEFausyaNCvDax8QntwoVMq1jlFYO4DbvY5xy7yCjKsop++w=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by CH4PR12MB968995.namprd12.prod.outlook.com (2603:10b6:610:51e::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Thu, 17 Dec
 2026 12:16:55 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Thu, 17 Dec 2026
 12:16:54 +0000
Message-ID: <f69773ab-e5cf-4610-b494-422f6543abba@amd.com>
Date: Thu, 17 Dec 2026 13:16:51 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 14/14] drm/amdgpu/doc: document GFX user queue recovery
 after an engine reset
To: Jesse Zhang <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Alexander.Deucher@amd.com, timur.kristof@gmail.com, lijo.lazar@amd.com,
 mnovales@amd.com
References: <20261217063402.2388301-1-Jesse.Zhang@amd.com>
 <20261217063402.2388301-14-Jesse.Zhang@amd.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261217063402.2388301-14-Jesse.Zhang@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0201.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e5::17) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|CH4PR12MB968995:EE_
X-MS-Office365-Filtering-Correlation-Id: faa452e4-db5a-49d6-7d1b-08df5c37a37a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|56012099006|11063799006|4143699003|261009223027099003|22082099003|18002099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261022075727099003|261026121527099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: mcf8Dwue9gySw05fSI/e0TPi/YqawTixqo7ACYZ880pGyOftsarXqF/8KNLfpyT41XeKSREscOoqn2gAqkc0v3VZt0jkLfG0PngDHYUS2wsL8T7drHxx9/436clg0HhtVbW4DNkXLnWRd/K6741i2Pb45wClm+kIzPpEtO2Ek4tVKKjZ4t+Oz09asS4TJBAXzY4GSXVRurGkJFY7+ur8xnUAgs4IJ0yiRKng5QWEWNdRa10xePS3/axrtkmAC0s9380QhiH9QwliBhQ5Qjvjz1IoLmivh73khRxt49y9AC41fiSd8QSD3/8G8VOTeg5uXwukFbeLO/MDzp+m9dOL+xajl6OCfDFriZYSEOSWychPF4LL1sRcjtpVpKAq2iQq2QcUun54UmkX5Qw+fsOU/4tNBY8pZaZK1J4C9Pr1UUvx3knq3UuzYlRCpDUDmHGWhRr73ODEte3CUiIMcJvcI0jvH2k/8ha1mWUy32Qq9xdUBWdIR6f0/O9neJOd2R9NBwGXOgJJ6K0xysCkYwUpimJHMOLu3UT5wrxrRX4S7Ug0Q4yJzZCTbtLMW2+fUHCSwvrDVds+IvYVAUaaHPBtB2Ct3e89xDnJhOoWP8qaSBULJxLokAqkcZRqcEZlluelgNJ2JjNM1IpS35RUwmKdcfq+wY+i4Ktf/46q6+Zsan8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022075727099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WEcxNDA2VTlPV001Q0NvbDV5S1BxazY0WGV6R1BEL2o2Z0VQWnQyUWVqbmxT?=
 =?utf-8?B?TXFzcldUSlYyUTJyZGtCekFlTlMxZkp0elF6YjJ3RldIMkJyQU5zeHZrSkJN?=
 =?utf-8?B?OHQxNXlCNy9MbTcrcHVDdUpyaHlLb3p5b012OWZNVkdYNEhQQzcyQ0llTTlh?=
 =?utf-8?B?Q244Mi9vOGpIT0I0emtnT1RxT2NZTEZmN0JmcVZPT012SllvRTZKWlNGNkM0?=
 =?utf-8?B?RjNRWmtYUDF5VzJGZ0tVbDY4anJVMDZmYkNpSVA2OW1Vd1dPcWdaUmVlWndF?=
 =?utf-8?B?dlBobWZZZURYVG1GSEtxRVltclZsT1hVYVBTeHVSYlV6MXVZTENRRURMdWRG?=
 =?utf-8?B?RDYzU1FBTGZUYWozdlNXU3JZdGZKMEFTV0lKeG9wa3ByUmQrM3pLZjl0MElK?=
 =?utf-8?B?OE9maFdhdnMxMzNTRHhZdEgrK0VORzZibHlTMGRjejZwTDhQZE5PcFVvWmx3?=
 =?utf-8?B?Yjd3Mndqc21iZlFpUDVPSGJyZDBya0ZQbUJ1YkUwalM2ZjY2RFQ0UmYyQUpp?=
 =?utf-8?B?eTNRTVpvM0drTnBlZ0d0ZzZqSEFYdzJrQjdyajN0alJETXVJZ3pLVW9ETHdy?=
 =?utf-8?B?YXBBdUNaWS92VVdDWWd6N2dEY2ZQWHo2clRSdlBXeUFSanY1OWtxYU1qZDcw?=
 =?utf-8?B?R0haZHlZZTJYMDY4TUtCdXlnbHUySTFTRHU2czdkMGZ1b1pOblZrVjd4RmlB?=
 =?utf-8?B?U0lQcnBCQVk4bTFxbE9LNUdOTDBYcUpUSW91WHFPT0lSVGdzYm81ZjF5OTh1?=
 =?utf-8?B?Yjd6Mk4zSXJkTGhTamNJbmRCWFE5bStUTFE5ekJsRVNIa2VzdW90WjgwOVdo?=
 =?utf-8?B?ZWQ2aXpsTnZjd285WmcxYXAxYlBmQUFOdmQ3ck9NOElJd1JNM3dreE1MbWQ2?=
 =?utf-8?B?UkhFVWhFNUlQdGxyNHljTjFBamF6YThTRElxd0o3bWlaemkyd2Z3VFZJbWFD?=
 =?utf-8?B?dGFiVHZiSmdlWjB5dDFYRlFtZkpuOGFET1d5ejNaMkx4dWZndGFxYWJNRUwy?=
 =?utf-8?B?TWVIWUNjQ3I1WDFjc0hiYmFYajN5d2wrZFk1SlNOcGRKRlNUZlJzT3NMQ3Mv?=
 =?utf-8?B?MXEzdXcwUmN5YVNUcmFKd1prOStQRWIzelJ2bjVncWcwZENEelF1QkJOTjlK?=
 =?utf-8?B?R3F5N0R3M1htRnZmOFJnYVhIVWJWL1VOWTE4cDBRM2kyd1ZqL2hiMUcvQjZq?=
 =?utf-8?B?UGpQK2dLTUJRcVNMM3VMWXJrQXMrNzBicGR3SWRNOWZtbFdwbUpvOTBTb1dr?=
 =?utf-8?B?bHJKVXFOSTJqeGdtWW5VaWhzU3JKTk41SDVKd0p6N0lEQmNMKzA1aDlucVBH?=
 =?utf-8?B?VWdWOUpVeWZvQVA0M0p0L3RTTTA4Tkg5V3ZMWXdyQzIwcVo2WE1Dbmd2cjNX?=
 =?utf-8?B?bHlsY0g1U2FlU3BKQmN2MXIvSVVTSU85SkprM3lqbWdzbUxZdVJhRHh5clpx?=
 =?utf-8?B?dTFvZllsWm91aUhyZjB5VUdYNXJRU0NhcXJEOUpkTXg1bklOOHNSMnVjSXJn?=
 =?utf-8?B?TUp6SXErUHlPVjBDQWVnRitDV3FPYi9langvSFVFa0VXWHplaFI4aVZjbmp3?=
 =?utf-8?B?VC9FaWJjYWdCNTBxVWJ6Vlo0cHlaN3BFVlh6NjlLSkFVQ0pleFFqRVBudVU1?=
 =?utf-8?B?allhN202bEd1UG1GL3VwREtIYU9FK0l5c2IzeUZmV0QvYXZhSEJLejVtREhz?=
 =?utf-8?B?Ni9hNkdiRGxMNUY0MFFwczhTODdKVzRwQXJYdkpoYlNjNXlERHF6WGdPS084?=
 =?utf-8?B?Slk0WnlQSDQvOCtqbXc1TWtXcG93NkUydWkxL3MzditOQ3UwUTVUWGw5UFhl?=
 =?utf-8?B?ZzBQVUVYZEpYN2JPK0hlOTRVSU1EUWdkb1c3OVRGTDFFdng2TDlVSHd2VlJY?=
 =?utf-8?B?MXpZeTNWS1F0Y3hqWlUzZ2E4aGdxZHN2WlByTVB2TWo3NE44TWphUm5uYzZu?=
 =?utf-8?B?Titrb3dDWGw2ZjhhdS9URTJGSW5yVDJjMnUyTVhOalJkdVFkcW9Sa0c4N2ox?=
 =?utf-8?B?Y0xKcm5YUUU0WHNvU1RBSU0zMFN5M1Zzdk9EUDVEMmswdjNZZElUM3lVaElj?=
 =?utf-8?B?NDJZVFVVRVluOVU4RUIwSFN2QmRBMHFSSTZOMXBDS2xqRDlzeHpPbWVMRERU?=
 =?utf-8?B?U21CV0pOSnBjWWlVMmRnMTVwdzdwNzZJLzU4QWUwYWt1YkFDOEtZbktzSDky?=
 =?utf-8?B?WWc4a212SUFZZHZ6SjA2YmZFZG5TeUY2OEJPemsyUVpYUzE0VVRrMHlPYThJ?=
 =?utf-8?B?WnY5UG56Y2RHa0NZenpMK3dPZG9aZnhyZHlPZnpkVWd1V1FqekpaTHRCd2p2?=
 =?utf-8?Q?7nlVd5s07i57MW4MaJ?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: faa452e4-db5a-49d6-7d1b-08df5c37a37a
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:16:54.7424 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FZ5o179X4N5sGakg1QFER4w2ZMHlkwCefz31Gsak/sasvObe0h34NVpqT8mw0bcr
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR12MB968995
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 07:33, Jesse Zhang wrote:
> Explain when a GFX engine reset leaves a queue hung and requires
> userspace to create a replacement.
> 
> v7: New patch.
> 
> Suggested-by: Timur Kristóf <timur.kristof@gmail.com>
> Suggested-by: Christian König <christian.koenig@amd.com>
> Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>

Reviewed-by: Christian König <christian.koenig@amd.com>

> ---
>  Documentation/gpu/amdgpu/userq.rst | 11 +++++++----
>  1 file changed, 7 insertions(+), 4 deletions(-)
> 
> diff --git a/Documentation/gpu/amdgpu/userq.rst b/Documentation/gpu/amdgpu/userq.rst
> index 88f54393b220..ed9813e4eb4f 100644
> --- a/Documentation/gpu/amdgpu/userq.rst
> +++ b/Documentation/gpu/amdgpu/userq.rst
> @@ -145,10 +145,13 @@ the queues are preempted, if the queue is hung, the preemption will fail.
>  Driver will then look up the queues that failed to preempt and reset them and
>  record which queues are hung.
>  
> -On the UMD side, we will add a USERQ QUERY_STATUS IOCTL to query the queue
> -status.  UMD will provide the queue id in the IOCTL and the kernel driver
> -will check if it has already recorded the queue as hung (e.g., due to failed
> -peemption) and report back the status.
> +A GFX engine reset cancels any pending work on a user queue that is still
> +connected to a pipe. The driver leaves the queue unmapped, marks it as hung
> +and signals its outstanding fences. The same applies if the driver cannot
> +remap a queue after the reset. The UMD must create a new queue to continue.
> +
> +The USERQ ioctl currently returns ``-EINVAL`` for
> +``AMDGPU_USERQ_OP_QUERY_STATUS``.
>  
>  IOCTL Interfaces
>  ================

