Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1E71606A332
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 19:30:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=b8sOuzeb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 835F111233A;
	Wed,  2 Dec 2026 19:30:33 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010014.outbound.protection.outlook.com [52.101.56.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 475DE11246A
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 19:30:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XOmLbTVzDHZIsChN40mJSAxlr+KJYfbOrWyHyHRxXcbd3YtyERgbGAdiEkj24vTKqYALuZ8vGd6EOktsqhfItlxLArnlS0TnYKwVzESyA7ZROkSYeVtC1111KyEfJvU7uFYDaxI1ciBQeL022Y7KhKtfdMGijvNpw3j59d9ZhoEWKCpdo7SbM7jTmCTiw3FHzlVFHzpgJv6E+n9ANmqCLfkhJTAr+iNQXxBSbg2WoHdOwg8zYZvvqGq8TXv6G01BzVBYYRNuhSGxliMD0jBZ7NPF84qi6MKz/TzWme7VFNc36reeHrqzqFYzHTLw62QllopT8InuJhGyuQSENviiNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ke6un2eJZT5ziShWcnhLTWx8jGnk6+EVO2onlvk4t/k=;
 b=yHEHg9CmX4YrJZrSY4s9LOj08xgpO5vUhTpeJDmuyqtFz6j0nOGD4aGgHf/pV34qXLcCY/9cmK4R8uW8In+29I7hlLXm14ZHcwB304WUReGtK/0K+jyfUBVmQIE5blz8aHVHMfVkWL3sy3id7wR9aqsRN83zTqjH4rkIYc0yF2dd3ipKLfNj4K0EGXVEMUapy0T0/vCOLzVJ5XmGawQR9kpcUh5rcA35Jyskg33PJkEeal2GjV+tj6Vf1Th9q8RZlVY/LB0q0XxlLWBwS72Ekv1LpzwE6x8QhGhQGbpKJR3u9r43egew9xokXO77PGbrwPAXEwT9XjMWTYB9Yb3FbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ke6un2eJZT5ziShWcnhLTWx8jGnk6+EVO2onlvk4t/k=;
 b=b8sOuzebnARm8uQOSGpf1rp+ejALX6hNcCQwBALANbtQSbB2fQ97vKLjgg0L6VEDWNmEKQ89TcGjhKiFb2A1D5YYqmEDCOO+tWLmWWwmN6nvHlAvT08trhJnMW6Nqg2csm801awJatpLu+iJz3qmqKGnU0W+ZLbz7aaZNfIggwc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LV8SPRMB0063.namprd12.prod.outlook.com (2603:10b6:408:242::10)
 by DS4PR12MB9818.namprd12.prod.outlook.com (2603:10b6:8:2a9::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 19:30:22 +0000
Received: from LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0]) by LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0%4]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 19:30:22 +0000
Message-ID: <9b4d250f-1275-4ed2-b389-74450d48755d@amd.com>
Date: Wed, 2 Dec 2026 14:30:21 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 7/7] drm/amdgpu: Add driver managed buffer copy
To: "Francis, David" <David.Francis@amd.com>,
 Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Cc: "kernel-dev@igalia.com" <kernel-dev@igalia.com>,
 "Koenig, Christian" <Christian.Koenig@amd.com>,
 Alex Deucher <alexdeucher@gmail.com>
References: <20261019130159.11739-1-tvrtko.ursulin@igalia.com>
 <20261019130159.11739-8-tvrtko.ursulin@igalia.com>
 <CHAPR12MB999247EA21DB639E1977E57FBFEF4C2@CHAPR12MB999247.namprd12.prod.outlook.com>
Content-Language: en-US
From: Felix Kuehling <felix.kuehling@amd.com>
Organization: AMD Inc.
In-Reply-To: <CHAPR12MB999247EA21DB639E1977E57FBFEF4C2@CHAPR12MB999247.namprd12.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: YT4PR01CA0309.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:10e::27) To LV8SPRMB0063.namprd12.prod.outlook.com
 (2603:10b6:408:242::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8SPRMB0063:EE_|DS4PR12MB9818:EE_
X-MS-Office365-Filtering-Correlation-Id: 03bc5eaf-5c3e-4827-6a70-08df50aab53e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|22082099003|56012099006|261021123027099003|261026121527099003|261102130727099003|261026140227099003|261021121427099003|261022105027099003|10067099003|261102123227099003|261028144727099003|261009223327099003|261009221227099003|261009221727099003|261009223027099003|261009220027099003|11063799006|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info: xDE1WGfQKfRrbUWETFZVUPNBtl/LOQyFaonR2VN/QVf4RYjghHTCcpkDzsbVYYDHsKXRG/2amJEtO6L5T9T4+qqnp9gvOpcep0wEdmQFUvWFY0o6ua3/UwyliWugP3hgMme+kFHTYjM0JPiePGKyTyG8sLDhvzpyeqB5Lc0NCiVt0xJUXfNR789JqJwkDCUzEzJ2ojkLY7j6/xc8cWztp9ut1MrPSw0f9DMigXpgUHz3d5wZ2Vc7K6NXAzDpsGEbXsM2gPIQ+ub74bz6+9bhk2RNA865P5orr5nlY9iplKIvGVvep+XZDyCzwiKl62c4FAbu8WZgBBzc9gq1XPrjis7wyamlMnJGfHO3pk9WzCY2/L71Ol8VDWa610i8YbiT9s6CyCAhoHp35s51/XVA+PP9WXD9CQMU1WnQ3cCkiR5LE3OHAT/d8DAoRvQBf3r/6KIXwQhL1aJSNRw9v1LGBPptAnRuDOBsJtv8p8nuq/ffiwzetTESZHRXL8mfFnJCSsqXPdaEARprzvIiv1b6jIeIlGQhdkXux2yWBaFZ0cddCAWRa2i+jnLsMtrGIWMF2y8dk1U9payVNTzYy/HatfzRO9bm+pltFEvy2v3rAQfGFZW88z4h1BqG5QJOOBTMSN5UIZLkOs6Y4q09V7prZy3MTikcqs+B5J4ZtN9PtB0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8SPRMB0063.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(22082099003)(56012099006)(261021123027099003)(261026121527099003)(261102130727099003)(261026140227099003)(261021121427099003)(261022105027099003)(10067099003)(261102123227099003)(261028144727099003)(261009223327099003)(261009221227099003)(261009221727099003)(261009223027099003)(261009220027099003)(11063799006)(18002099003)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dVBMT09QNmdlSHNpdUNBaWFZckdpMzF3VTl1S3o5aUtsRm1FVVZEakJGQ3k0?=
 =?utf-8?B?cjQrL1BQTDZ3bU05TnRGZDVyVldMU0hQMUJ1Z0ZlNFhWQ2NCUmU1UnVuSXhU?=
 =?utf-8?B?Sm1nb0R3T1Z4SmZ5Qkowa2ZiWUxkN09JTlVjbEIrQ2JUd21nYlNDOUtEZ2JY?=
 =?utf-8?B?dTNuU2t4WEU3dTJiNDZPelpyQjlGekpZQnhzcFhBS2J2d2hObi9sNGtDTkNz?=
 =?utf-8?B?dFF6b1VoSFI5NkhZY2NYWWhtWlFqcVRUT01qN0xZRFVLN0hpN3A3NFVKM0Rj?=
 =?utf-8?B?YW11eHRwTDlsTUtLYk4zbURJUngzOHlhSURSU2dBdW5xY0JTcmVpR09DRUh2?=
 =?utf-8?B?eVVmTlVuOVZtNVVhZlE4YzkrclVxZkRHTW5TR2VFS28xbER3czNjbGZkVG1I?=
 =?utf-8?B?cG9QanF5TUpFbnFTTS9JdzlBYjIzWUJ5RFVFNFUxTDZkTnB3WjlNR2l2NlRM?=
 =?utf-8?B?dHdYd2l6YUlFcE1DbjZkMjN1TlArbEMvL0wxMk96NXUybldNSVhITnNsTmUr?=
 =?utf-8?B?bkpGbytESjNZSFZ3OG1aOGt5VHV0NHJsTmR0eTlLK1FlUSs2UkhWUzIzY1Uy?=
 =?utf-8?B?bll4Rk5SMzRjaEMycVdKaG4wcWNEZ0RlSk9pUXZsd0JzMTN1R3dMZFdVQkxN?=
 =?utf-8?B?ak4vVHJaZStBYnhDRmVscTdBZlUzaEE0SmdxNngzYjd3clo1WmVjL3BqcGlj?=
 =?utf-8?B?bjduSTY1UXFpaDB0QTl0TnJIdFB0UFA2NVc4NCtmaWo0S1pTeGEybUk1Z21N?=
 =?utf-8?B?elVaRldQWU5lTlFDZEs1Q3hOeUx2bGNOMDc0TWR0dGJ0emlwQ3dGNDUwdW91?=
 =?utf-8?B?bTdielBvSGhkclBaejV0RlRvWnlTS3h1THRZKzhNaFNveUp0Slp5T1VDaGdx?=
 =?utf-8?B?eUlvQzY2N1h2cEJqVUh0OXJDYzFLRFhoYW5ackpyT0FxQThGUnZ3RGpmZXNo?=
 =?utf-8?B?aVprc3FvWEtMUGtPZTNBbStvd2QxWXFPekQ0MUpOcFUvdkZsTmVjdnU1NGpL?=
 =?utf-8?B?ZkV1NllQZ21EN0ZuY2d2L25zeDA2alB5OUpIMTYzY2s0SFBuN2x5TFJyY0NB?=
 =?utf-8?B?ZzZyNk1kN3RzUVJJbkNNMHgram82eGFXOEVVcmJ4NTBJZWhsMEIvYmVFNHZC?=
 =?utf-8?B?cnlxQWRST0g5NS9KMVFaMDJrN1gyZm5LNW1iRENscEppL0NmRVhDSjNJR1dD?=
 =?utf-8?B?bEdRNUxibUZqNVVIWU8vY1RFdnM4L1lxY21HMTE0Q3NDem44YmFZYU1WNUI2?=
 =?utf-8?B?SDJLdnNIZzVON3FjRHh2NktQbXBybSthS0RadTZNMHJldWgyYjhwdUEzVFdn?=
 =?utf-8?B?bWN3WW00N3FmQ0FxcmdVMjRvam9oTXk1MDR0aVZyZi9taW05UVNZbGpwdTU0?=
 =?utf-8?B?V01PUTJHWllXVU9ma3FzVFBEcFdSRVc1RG9qbms4T0d0d0g2aDZINzVnZGNj?=
 =?utf-8?B?c3l4dEs1VnJBZjBxZENCUDZvcUFjdFNFSFlFVUJ6Q29nMDVOUkZyb3Z0TER2?=
 =?utf-8?B?SEkwaXFzcWVEaXZyVXFyOU41Zm85c25PVGhCM0pURUhZamc5TklTYlhkZHpW?=
 =?utf-8?B?N3JETFlRUjU2bkh6NVRydEtFYjg3ZEI0eXdSSm8wN0xwKzFJNEFrZjRFTGdP?=
 =?utf-8?B?N0w4SEFVSHo3M253dThwTlpieGZubWFvTG9JUW80THF5cDNNUjM0YVV6Z3B4?=
 =?utf-8?B?OTBoZExFWWF3OVBHcldnWlIwcU10WUpKRm5WbXBsamdaNEtraFdiR1FkRGZL?=
 =?utf-8?B?bmhYNFRDakx4S1U4ZXVHMmhjcURzVEp2aHp0UXZqZ2xkeGRWbzdjTVZKdC9o?=
 =?utf-8?B?US9ZVWh0YWxtNnNpa0tLL3lpQ3dvWEJBd2x2cVNDWEx0am1mSTk1VDNGYVlk?=
 =?utf-8?B?YkZrSGtMbDZDSW52bkk0Wi9ZL1REWDBtMk5rTDJsT3UzaFp6WEFtZVF3d3hy?=
 =?utf-8?B?S3NmYzhSVmpVWXkwaitocGNWTmVqVGZzYmtQUDJMR0xjMWlIRGhmUjQ2c1NL?=
 =?utf-8?B?clZFMzBzNjl6M3ZyUS84b2taTjBzMGlNYXlVVjRKWGpja0tUZXdubWl0YWtj?=
 =?utf-8?B?clJEWTlMVHJYRWJLTGUvOXhTcnhIMk5NNkFmVUtDdlBKSFdzTXFQMTNrOHlr?=
 =?utf-8?B?TkhudXhiRUx0eDF6VkJza08yWEpOK3pJSjQ5R05udCtXUjhEdUF6MnVWaWFu?=
 =?utf-8?B?bWFyaU5tT3FMN0s3amtYNTd3VGlZdFBKeTRYZU9wdDhTR2ZmTDhRWlhFbUI0?=
 =?utf-8?B?aElVWUFyMkZqZDRFS2FxNURhT2ZIMWJsQTBvZ0FHQVdGaHgzbmJlU3BQQzhz?=
 =?utf-8?B?N1FMVitvY09MZUZUSk5iZTFBcFdUOVZhWWhHeUxQZEU4WE5qUHNTQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 03bc5eaf-5c3e-4827-6a70-08df50aab53e
X-MS-Exchange-CrossTenant-AuthSource: LV8SPRMB0063.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 19:30:22.6965 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eTvq3bivngEDBEAuISt+Bn6rUOAuYaHSKIy+H+h8ZsjGvpAJ/v7JJfRf1VD83tcHUr/byujz7mbjwKqsbhj23w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9818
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I don't understand what kinds of objects cannot be exported as DMABuf. 
Are these things like GWS or OA objects? Or userptrs? And would this 
solution even work for them in the first place?

Regards,
   Felix


On 2026-12-02 14:24, Francis, David wrote:
> Looking over this, it all looks correct to me.
>
> I would appreciate if Christian or Felix could weigh in on whether
> this poses any security / abstraction issues exposing an interface
> like this.
>
> But I'll give it
> Reviewed-by: David Francis <David.Francis@amd.com>
>
> ________________________________________
> From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> Sent: Monday, October 19, 2026 9:01 AM
> To: amd-gfx@lists.freedesktop.org
> Cc: kernel-dev@igalia.com; Francis, David; Koenig, Christian; Alex Deucher; Kuehling, Felix; Tvrtko Ursulin
> Subject: [PATCH v4 7/7] drm/amdgpu: Add driver managed buffer copy
>
> Saving and restoring buffer object content poses a challenge for the
> checkpoint and restore process for at least two reasons.
>
> For example not all objects can be exported as dma-buf to enable copying
> from a separate client context, neither can any objects be easily copied
> from the same context since the injected CRIU code is unaware of the GPU
> virtual memory free and allocated ranges.
>
> Lets bypass both problems by simply exposing access to the already present
> fast kernel copy via a new DRM_IOCTL_AMDGPU_GEM_COPY_BUFFER ioctl.
>
> By giving the kernel simply the source and destination handles it is able
> to copy them without the need for objects to be mapped, or shared with a
> separate client.
>
> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> ---
>   drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c |   1 +
>   drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c | 125 ++++++++++++++++++++++++
>   drivers/gpu/drm/amd/amdgpu/amdgpu_gem.h |   2 +
>   drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c |  14 +--
>   drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h |   7 ++
>   include/uapi/drm/amdgpu_drm.h           |  13 +++
>   6 files changed, 155 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> index 79d57659d748..c78e8c048c63 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> @@ -3141,6 +3141,7 @@ const struct drm_ioctl_desc amdgpu_ioctls_kms[] = {
>          DRM_IOCTL_DEF_DRV(AMDGPU_PROC_OPTIONS, amdgpu_proc_options_ioctl, DRM_AUTH|DRM_RENDER_ALLOW),
>          DRM_IOCTL_DEF_DRV(AMDGPU_UALINK_HANDLE, amdgpu_gem_ualink_handle_ioctl, DRM_AUTH|DRM_RENDER_ALLOW),
>          DRM_IOCTL_DEF_DRV(AMDGPU_GEM_LIST_CONTEXTS, amdgpu_gem_list_contexts_ioctl, DRM_AUTH|DRM_RENDER_ALLOW),
> +       DRM_IOCTL_DEF_DRV(AMDGPU_GEM_COPY_BUFFER, amdgpu_gem_copy_buffer_ioctl, DRM_AUTH|DRM_RENDER_ALLOW),
>   };
>
>   static const struct drm_driver amdgpu_kms_driver = {
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> index e3d3e205a4fa..7ad14bdfa292 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
> @@ -30,6 +30,7 @@
>   #include <linux/pagemap.h>
>   #include <linux/pci.h>
>   #include <linux/dma-buf.h>
> +#include <linux/dma-fence-chain.h>
>   #include <linux/dma-fence-unwrap.h>
>   #include <linux/uaccess.h>
>   #include <linux/pm_runtime.h>
> @@ -1300,6 +1301,130 @@ int amdgpu_gem_list_handles_ioctl(struct drm_device *dev, void *data,
>          return ret;
>   }
>
> +/**
> + * amdgpu_gem_copy_buffer_ioctl - copy buffer object content
> + *
> + * @dev: drm device pointer
> + * @data: drm_amdgpu_gem_copy_buffer
> + * @filp: drm file pointer
> + *
> + * Returns:
> + * 0 for success, -errno for errors.
> + */
> +int amdgpu_gem_copy_buffer_ioctl(struct drm_device *dev, void *data,
> +                                struct drm_file *filp)
> +{
> +       struct amdgpu_copy_mem src_mem = {}, dst_mem = {};
> +       struct drm_amdgpu_gem_copy_buffer *args = data;
> +       struct amdgpu_device *adev = drm_to_adev(dev);
> +       struct drm_gem_object *src_gobj, *dst_gobj;
> +       struct amdgpu_bo *src_bo, *dst_bo;
> +       struct dma_fence *fence = NULL;
> +       struct dma_fence_chain *chain;
> +       struct drm_syncobj *syncobj;
> +       struct drm_exec exec;
> +       unsigned int e;
> +       u64 end;
> +       int r;
> +
> +       if (args->mbz)
> +               return -EINVAL;
> +
> +       if (!args->syncobj_handle || !args->timeline_point)
> +               return -EINVAL;
> +
> +       src_gobj = drm_gem_object_lookup(filp, args->src_handle);
> +       if (!src_gobj)
> +               return -ENOENT;
> +
> +       dst_gobj = drm_gem_object_lookup(filp, args->dst_handle);
> +       if (!dst_gobj) {
> +               r = -ENOENT;
> +               goto err_dst;
> +       }
> +
> +       syncobj = drm_syncobj_find(filp, args->syncobj_handle);
> +       if (!syncobj) {
> +               r = -EINVAL;
> +               goto err_syncobj;
> +       }
> +
> +       chain = dma_fence_chain_alloc();
> +       if (!chain) {
> +               r = -ENOMEM;
> +               goto err_chain;
> +       }
> +
> +       src_bo = gem_to_amdgpu_bo(src_gobj);
> +       dst_bo = gem_to_amdgpu_bo(dst_gobj);
> +
> +       if (check_add_overflow(args->src_offset, args->copy_size, &end) ||
> +           end > amdgpu_bo_size(src_bo)) {
> +               r = -E2BIG;
> +               goto err_sizes;
> +       }
> +
> +       if (check_add_overflow(args->dst_offset, args->copy_size, &end) ||
> +           end > amdgpu_bo_size(dst_bo)) {
> +               r = -E2BIG;
> +               goto err_sizes;
> +       }
> +
> +       drm_exec_init(&exec, DRM_EXEC_INTERRUPTIBLE_WAIT, 0);
> +
> +       drm_exec_until_all_locked(&exec) {
> +               r = drm_exec_prepare_obj(&exec, &src_bo->tbo.base, 1);
> +               drm_exec_retry_on_contention(&exec);
> +               if (r)
> +                       goto err_unlock;
> +
> +               r = drm_exec_prepare_obj(&exec, &dst_bo->tbo.base, 1);
> +               drm_exec_retry_on_contention(&exec);
> +               if (r)
> +                       goto err_unlock;
> +       }
> +
> +       src_mem.bo = &src_bo->tbo;
> +       src_mem.mem = src_bo->tbo.resource;
> +       src_mem.offset = args->src_offset;
> +       dst_mem.bo = &dst_bo->tbo;
> +       dst_mem.mem = dst_bo->tbo.resource;
> +       dst_mem.offset = args->dst_offset;
> +
> +       e = atomic_inc_return(&adev->mman.next_move_entity) %
> +                             adev->mman.num_move_entities;
> +
> +       r = amdgpu_ttm_copy_mem_to_mem(adev, &adev->mman.move_entities[e],
> +                                      &src_mem, &dst_mem,
> +                                      args->copy_size,
> +                                      amdgpu_bo_encrypted(src_bo),
> +                                      dst_bo->tbo.base.resv, &fence);
> +       if (r) {
> +               goto err_unlock;
> +       } else if (!fence) {
> +               r = -ENXIO;
> +               goto err_unlock;
> +       }
> +
> +       dma_resv_add_fence(src_bo->tbo.base.resv, fence, DMA_RESV_USAGE_BOOKKEEP);
> +       dma_resv_add_fence(dst_bo->tbo.base.resv, fence, DMA_RESV_USAGE_BOOKKEEP);
> +       drm_syncobj_add_point(syncobj, chain, fence, args->timeline_point);
> +       dma_fence_put(fence);
> +
> +err_unlock:
> +       drm_exec_fini(&exec);
> +err_sizes:
> +       if (r)
> +               dma_fence_chain_free(chain);
> +err_chain:
> +       drm_syncobj_put(syncobj);
> +err_syncobj:
> +       drm_gem_object_put(dst_gobj);
> +err_dst:
> +       drm_gem_object_put(src_gobj);
> +       return r;
> +}
> +
>   static unsigned int amdgpu_gem_align_pitch(struct amdgpu_device *adev,
>                                             unsigned int width,
>                                             unsigned int cpp,
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.h
> index 0e17d9fc665f..64529680fdad 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.h
> @@ -71,6 +71,8 @@ int amdgpu_gem_list_handles_ioctl(struct drm_device *dev, void *data,
>                                    struct drm_file *filp);
>   int amdgpu_gem_list_contexts_ioctl(struct drm_device *dev, void *data,
>                                     struct drm_file *filp);
> +int amdgpu_gem_copy_buffer_ioctl(struct drm_device *dev, void *data,
> +                                struct drm_file *filp);
>
>   int amdgpu_gem_metadata_ioctl(struct drm_device *dev, void *data,
>                                  struct drm_file *filp);
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> index c1b972258e93..0254a006e2f1 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> @@ -308,13 +308,13 @@ static int amdgpu_ttm_map_buffer(struct amdgpu_ttm_buffer_entity *entity,
>    *
>    */
>   __attribute__((nonnull))
> -static int amdgpu_ttm_copy_mem_to_mem(struct amdgpu_device *adev,
> -                                     struct amdgpu_ttm_buffer_entity *entity,
> -                                     const struct amdgpu_copy_mem *src,
> -                                     const struct amdgpu_copy_mem *dst,
> -                                     uint64_t size, bool tmz,
> -                                     struct dma_resv *resv,
> -                                     struct dma_fence **f)
> +int amdgpu_ttm_copy_mem_to_mem(struct amdgpu_device *adev,
> +                              struct amdgpu_ttm_buffer_entity *entity,
> +                              const struct amdgpu_copy_mem *src,
> +                              const struct amdgpu_copy_mem *dst,
> +                              uint64_t size, bool tmz,
> +                              struct dma_resv *resv,
> +                              struct dma_fence **f)
>   {
>          struct amdgpu_res_cursor src_mm, dst_mm;
>          struct dma_fence *fence = NULL;
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h
> index 6967b5a06d20..0bdf28a00398 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h
> @@ -276,4 +276,11 @@ void amdgpu_ttm_mmio_remap_free_sgt(struct device *dev,
>                                      enum dma_data_direction dir,
>                                      struct sg_table *sgt);
>
> +int amdgpu_ttm_copy_mem_to_mem(struct amdgpu_device *adev,
> +                              struct amdgpu_ttm_buffer_entity *entity,
> +                              const struct amdgpu_copy_mem *src,
> +                              const struct amdgpu_copy_mem *dst,
> +                              uint64_t size, bool tmz,
> +                              struct dma_resv *resv,
> +                              struct dma_fence **f);
>   #endif
> diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_drm.h
> index ac0e7811c389..8de748f37e2f 100644
> --- a/include/uapi/drm/amdgpu_drm.h
> +++ b/include/uapi/drm/amdgpu_drm.h
> @@ -61,6 +61,7 @@ extern "C" {
>   #define DRM_AMDGPU_PROC_OPTIONS                0x1A
>   #define DRM_AMDGPU_UALINK_HANDLE       0x1B
>   #define DRM_AMDGPU_GEM_LIST_CONTEXTS   0x1C
> +#define DRM_AMDGPU_GEM_COPY_BUFFER     0x1D
>
>   #define DRM_IOCTL_AMDGPU_GEM_CREATE    DRM_IOWR(DRM_COMMAND_BASE + DRM_AMDGPU_GEM_CREATE, union drm_amdgpu_gem_create)
>   #define DRM_IOCTL_AMDGPU_GEM_MMAP      DRM_IOWR(DRM_COMMAND_BASE + DRM_AMDGPU_GEM_MMAP, union drm_amdgpu_gem_mmap)
> @@ -85,6 +86,7 @@ extern "C" {
>   #define DRM_IOCTL_AMDGPU_PROC_OPTIONS  DRM_IOWR(DRM_COMMAND_BASE + DRM_AMDGPU_PROC_OPTIONS, struct drm_amdgpu_proc_options)
>   #define DRM_IOCTL_AMDGPU_UALINK_HANDLE DRM_IOWR(DRM_COMMAND_BASE + DRM_AMDGPU_UALINK_HANDLE, union drm_amdgpu_ualink_handle)
>   #define DRM_IOCTL_AMDGPU_GEM_LIST_CONTEXTS DRM_IOWR(DRM_COMMAND_BASE + DRM_AMDGPU_GEM_LIST_CONTEXTS, struct drm_amdgpu_gem_list_contexts)
> +#define DRM_IOCTL_AMDGPU_GEM_COPY_BUFFER DRM_IOWR(DRM_COMMAND_BASE + DRM_AMDGPU_GEM_COPY_BUFFER, struct drm_amdgpu_gem_copy_buffer)
>
>   /**
>    * DOC: memory domains
> @@ -216,6 +218,17 @@ union drm_amdgpu_gem_create {
>          struct drm_amdgpu_gem_create_out        out;
>   };
>
> +struct drm_amdgpu_gem_copy_buffer {
> +       __u32   src_handle;
> +       __u32   dst_handle;
> +       __u64   src_offset;
> +       __u64   dst_offset;
> +       __u64   copy_size;
> +       __u32   syncobj_handle;
> +       __u32   mbz;
> +       __u64   timeline_point;
> +};
> +
>   /** Opcode to create new residency list.  */
>   #define AMDGPU_BO_LIST_OP_CREATE       0
>   /** Opcode to destroy previously created residency list */
> --
> 2.56.0
