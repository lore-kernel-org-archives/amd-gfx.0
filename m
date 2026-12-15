Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4752A606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:17:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kPtuaZdX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D902610E4D5;
	Tue, 15 Dec 2026 08:17:25 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012035.outbound.protection.outlook.com [52.101.48.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8325510E4D5
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 08:17:19 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y6/NDScpn71LXJRDIl+1cuR6Pba0cb3F1eHWeMCgtBZJ+v2YQnh8a1CfkZnRSWCkS2bxw/mC1ph21euQnWzzR+nYfXL321iHsGXavmnz3A6I09kec3/CETAWIkL00QLqPbKA6HGizztlFgWN3i1AMkTD7tVPKwAgTUTjMtaq4+V4MAM0d8wKxEiWJjPrfxrP4GYZmvu/5xcX9/OXiLZfCigRfdBJZ+bxwWLhyecaMgPHTKj9PkSflndGppsUgKtCqz/m0L+Xm9+alYMqRANuSwZoJL4TSxNxlhUN1dTIePFaN8MDzS2rSPpUBs64+ekez5YmP0wt/pA4etRaruLCsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Fi3aPGNOuLA7Gvutm9CoeiE0HTUHV5N4WVY/wAc1OKw=;
 b=T6ZeUuh5VzyWShZY1EwtVU3FGJEmSGJQR/o9kKOD5MuKiwEF3sWsRgEAP0A9fnPgJJoJzHOGW9iqccvM5D9nMR/feXNSOcZVgFmD1PyDWsP7VVmsY2sgOWKsMrN+Dn2FfiBDT2YUB8q87WfH+SPqwETXb+iyJl8T3y+tpZQHts79LkYplJKxOB2Sgl2zEkEeEskwBvKUdbEo6E6wGTT4deglmEbCSGrCDpGA6NuJsWtqVA8xkEKy70ECrYQa8N6w3qBpotVOvs8rLWEgNP+eOPJesXYYDBWkC3vxz+1nsIB4yoIci3oQvmQfKi622kcXTdCcTIjak+2cm8fzCeOy8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Fi3aPGNOuLA7Gvutm9CoeiE0HTUHV5N4WVY/wAc1OKw=;
 b=kPtuaZdX9Sjl/YTBwhS08Rxi6EaKXwLE/78cjY0cXSjxz9/RvZflV0/sgaUA/TTUwsDUopeTQPlqNKPwfuW5GazLhpafnS/B3gYAgTltIDjYn69YwuYz2KYdaES/iLNyG+DcX2AmFfDLTMZXcP0boXoowwnZ7T82NyCrqu1Hd6E=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by DS7PR12MB5720.namprd12.prod.outlook.com (2603:10b6:8:73::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 08:17:16 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Tue, 15 Dec 2026
 08:17:16 +0000
Message-ID: <cc6ffdd4-d517-473d-b200-e26413e55b5f@amd.com>
Date: Tue, 15 Dec 2026 09:17:13 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu/userq: wait for cross-device fences in the
 kernel
To: Prike Liang <Prike.Liang@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Alexander.Deucher@amd.com, Jesse.Zhang@amd.com, Sunil.Khatri@amd.com
References: <20261215071241.1167346-1-Prike.Liang@amd.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261215071241.1167346-1-Prike.Liang@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0310.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f6::15) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|DS7PR12MB5720:EE_
X-MS-Office365-Filtering-Correlation-Id: e90cc895-53cc-4f28-c7a9-08df5a83d459
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|56012099006|11063799006|261009223027099003|18002099003|22082099003|261102123227099003|261022105027099003|261021123027099003|261026140227099003|261022075727099003|261028144727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: nwfbjoCOrXKZgbVFDuBdVI3l7+iWTCqDLnH2zHXv8BQpT19liIJPiNFlW44t8TdEIKkkFf+10nDHasUVHRlUarA1e2wQZ7FbHqgbXtDp9f/dTvJ3xlBMpIQSQTDFAiYYNuDf+ize88cdhZgTROUt8Vf7l/HlHwKxCyC+VNONl7ogxl3TvDKCpYuJvfBrsVzqJDSaM6hrMLGXiepVhcrybbJJzZJ/P+86/SrPitkLz6cylIcA5zgdFmF7DIh2EDnDhZqP4KbZsBlZFCFAR2uRAPjF4UvW7BVJglnXymGst6DUs+2LpF8Uxq+9+vGxxE4e4X8uFYcVLSbhaz8e4ZvlpT86OZADUNydGyU8JzKIl5XvL7hitaUuO5STi0KNenu4BIR/tEg635lxYQXRjePzdjhRkaqUEvoT19uD7O+cQMrx/fy5sEbX15TH/dJtlTxCssttAmrc6pCMEJT0wPGu34qF1tQfD69SHdmlkYdxdCJxvBZkHX6IgrIPUeE/vYOOfRtvCZRvXCqywvRD20xFZCHJS9zGgvMjh+mkY4Daq9QA/v6NbKiTaR/AMvX/FG2zTB7i62E/BE5VcK+6bzy8E2AfYDuLLhsIv4y6e68QBXAlEkOn3VfZpRFLs2PiMtXbR4M7/U9e4hr75TFuilBfGM6u8UAerAHQ9gOjbMgd6Rg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261022105027099003)(261021123027099003)(261026140227099003)(261022075727099003)(261028144727099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OVFTeG5PQlF1OWtETEFSdnZXSytPMnpvVzJCUjZNNFBFSFlYSEt0VDZvNisr?=
 =?utf-8?B?Y2Rnb0pPa1VEMkZ5ejlWYWIvSWJrTmNkdWNXSCtqQTNGWXU1d0RkV2hLUStl?=
 =?utf-8?B?UUwwR2V0b0xOZ2tKQ0pIN3h3YSs1Nld6ZmtOVFlUeTVTKzZ4YmdwSHlQT25i?=
 =?utf-8?B?eEdnZ2h2Yk8vWDUybXoweTI3Z1licEU5QVJmZmIycUNQT0RsNFNjdFQ5Slhp?=
 =?utf-8?B?eFF5dWhybmNFNzRpRUJxdTV1WDc0bjNObm41L0VldzRCa1lPSzI4OUU5N2tv?=
 =?utf-8?B?NTNEUDFTdTJnV0VDUS9hODNyQnMyZ3VKOHRoL1NiaVkvMmsvS2J0aUVyWnla?=
 =?utf-8?B?ZTV6L2crVDJVT1UvSkRLejRpLzVtbHB4elZGWTkyV09iNm5yYXkvMTNJbWJl?=
 =?utf-8?B?amNVdjQ4cWc1ME9kMldnVDBwVkgza1BFbWxlL29XQ3h5V2hjdkt0R2pQYU84?=
 =?utf-8?B?R3Q4VTBHam44aTZiMnRaSGppQ1RsbDdqRGFrTEQ4S29GOEQ4TVVPeWRuc3Iw?=
 =?utf-8?B?bU8wMGpJQXp2ZW5WbVdmUWlrKzFuMGF5OFUrSmtZTk5TSVZiMnFpM3NFZkRi?=
 =?utf-8?B?emxSRmtZRVViZlBhV09UUGN5YytjOHFKQnQrTWJrak15VGhlTGd0aDhvRWhu?=
 =?utf-8?B?QzJtbmdaM3dXUE1RUmdac0V0eDhGZG9xWXRRWW9iNCtZODFhZXFXYjZDSE9n?=
 =?utf-8?B?Ykg3Vk8yZXBrb1RYUWc1K09nSUUwOWEzTklJRFZyWnJLYmpoSEljRktTYUwr?=
 =?utf-8?B?Wm95ZTUzbkVLOEZFZGFZZldoZ3I3WEVlSnFPVmV2N0JYdVBMRGROTnFsNUdp?=
 =?utf-8?B?NHZGK2RkaXB6UDFFMWozNUhkZ3BESzNJdXVYL1haZExZQ0pDNFo2eThNZGpj?=
 =?utf-8?B?NkxTOHcvQ2lmWE0zbjdXYlo5ZU1FVU00ZVhKL2ViYU5rL3lzRmNvOSs3dzJu?=
 =?utf-8?B?NGU1bkJteng3eXVVckt4Nm4vZDMzdEJSKzI0R1o0ZWlTN2ZGWnZQQmhvZFdT?=
 =?utf-8?B?bEVPTUxpVUozNkpYK0ZlaVdYNWZ4dGpwRnYvcXRPbGRySDdHdDRuajdYTHlw?=
 =?utf-8?B?ZGx4eURkaGQvOFlVdEwxZVZFUlpIYWExRTdOSUpqeVI4V2U5NU1yblFEU1Vs?=
 =?utf-8?B?Vlh2ZXh6cElmQWY2dmNkTE9yb2wrZjQzSVYyeDliZ2pHOHpyczFIdlFHZjhI?=
 =?utf-8?B?SUNyNmRDbFhTUGt5cGNSU3lxZThYV0pXZGkvbTFiaUQxWnZyNUJ6Ym9UMmE5?=
 =?utf-8?B?MWxIRWkyMWJiN1lCUnlkQ0liOGVvOEVRVGRkTVhMOW5OS0l1MTg4UTMza3Bn?=
 =?utf-8?B?ZXArVXBQRjFrY0R6M3lkSzMzR3RJNE8wNkltOVhRLzRpQkZ6SThydFVKLzIy?=
 =?utf-8?B?ZE5WeFhVVDBTdGkxZzdPZ1F0dCsrdnNKNDViMXVQNFFIbmpUVGlNTWJ4SzU4?=
 =?utf-8?B?Ky9STmtPQlh0RGhSNURlUnFTdU9TdmY1RWo0UW1RNHlYanhUSTdZa2tPMzNr?=
 =?utf-8?B?OVlKT21xK2lDdnE2Ui9KRmNjWjJrS2pDdStMaFdKTDkzdmNZS1k1STBPdU5T?=
 =?utf-8?B?eFEzeVk4YkFsNlloWlpxYmQ2dFZ2c3dUSlhZaW9xRUVKMVczVkllaUJCUEJE?=
 =?utf-8?B?Zmd5Vy9yRjFONVRrNmE0b2NJN2NyRURzK2RVcmVES3hQYlFYcWg2K2xlRHBP?=
 =?utf-8?B?em5hZTZxMnMwSk9rZndMaEVPdkhvVEtyN0F5aktobWhDdUpGZkNZaTNwTUtF?=
 =?utf-8?B?R0gzUi93YkI2VEdacEN1QmdaM2M4S2wyY2x5bmIwbFJSWGhBWmhQem8xbG5D?=
 =?utf-8?B?dVMyZlVtc3lzRkM0a3ZwTHhEK3NKZ2xhZDUxa3U3VGFRZGxkc05wRzRlTWFC?=
 =?utf-8?B?RzVIZFFtRTF6MHF1S3MvN0FndUFRNG9FVVVvQ3pMK3QyY29UUDFIbktLRDFx?=
 =?utf-8?B?VXZVMy91ZUlnVkZNb0dybGwxNWdzREZGa1Q3N3lJcDBHTk1OWjRFN3FLU3Ew?=
 =?utf-8?B?TUJFM1RJaVA4VmVGSnY1amh5NkRSdklEWk9HSXE5azdad25ZUCs5b3FhSTlS?=
 =?utf-8?B?R3pjaFdmTXZnQzBKUDFHTXpkOXhrUG9pakpHZnRGbGhhdGdjYi9MbG0vc3dY?=
 =?utf-8?B?K2xxSnJSemtvU2NEY21uVEVpYnlvL2lzUXhwdDVnR0FiNEU0STJTR3h6anh5?=
 =?utf-8?B?UEFZd2x0bDJ4WlJta0xwSGZobXVUZnZVR21manRkZStPQ29UZGxXZGdWQ3Z4?=
 =?utf-8?B?ZDFlbUdhOTNab3k3QkRJVitqN01yL3dkcURQQ0lTdW1NYjhZTXR6enFPQ0w1?=
 =?utf-8?Q?VqEhE+/l1+IgiFIPFb?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e90cc895-53cc-4f28-c7a9-08df5a83d459
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:17:16.1606 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: txb5v7z/C4Ac1vHCfLKNuJ8ah70pzCJEvjFGztcdPYX+Q7yozVjvv94fOjWe0FKN
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5720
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 08:12, Prike Liang wrote:
> USERQ_WAIT can pick up a user queue fence from another GPU through a
> shared BO or syncobj. The waiting queue's VM maps its own GPU's seq64
> BO, so the producer's virtual address can refer to an unrelated slot.
> A GPU wait on that slot can complete too early or never finish.
> 
> Use dma_fence_wait() for fences from other GPUs. Only return a seq64
> address and value to userspace when the fence and the waiting queue
> belong to the same device.
> 
> Fixes: a292fdecd728 ("drm/amdgpu: Implement userqueue signal/wait IOCTL")
> Signed-off-by: Prike Liang <Prike.Liang@amd.com>

Reviewed-by: Christian König <christian.koenig@amd.com>

Good catch, how was this found?

Thanks,
Christian.

> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c | 7 ++-----
>  1 file changed, 2 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
> index dd976a50e053..0d8bee84f9cf 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
> @@ -890,11 +890,8 @@ amdgpu_userq_wait_return_fence_info(struct drm_device *dev, struct drm_file *fil
>  		u32 index;
>  
>  		userq_fence = to_amdgpu_userq_fence(fences[i]);
> -		if (!userq_fence) {
> -			/*
> -			 * Just waiting on other driver fences should
> -			 * be good for now
> -			 */
> +		/* The wait queue's VM maps only its own device's seq64 BO. */
> +		if (!userq_fence || userq_fence->fence_drv->adev != userq_mgr->adev) {
>  			r = dma_fence_wait(fences[i], true);
>  			if (r)
>  				goto put_waitq;

