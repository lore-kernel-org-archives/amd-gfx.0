Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F91606A339
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 13:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QQYZZoBg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D38810EBC3;
	Wed,  9 Dec 2026 13:08:29 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012005.outbound.protection.outlook.com [40.107.209.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 138FC112293;
 Wed,  9 Dec 2026 13:08:23 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WNqSwQI/LvTFMfa6rr09qWeGHprQYrpoCd2H1FLSufnUVNiKUNdNaiZCG3uLkTWh90T+LWPmoT7rqNpCbbtMAXy1QG8OAUNKk+ysy91uvSXAszkXAjmcv7zQKekdB6fLir/Q0ACq8VlTRRdCKHjV7c6RTV2jEPGAH/kOHQSsQ5Qa5fV/ho0At3TY2n1Dv4PEjrwiStuktYDGPlW1+KBbVJh7Wc/0faJNeBpw74voFAt7uq78dTzSzAE2z7gg8BO3Gqd9fIu7xI1Sf9PTyooLH4yjzZshpO7tQDuZHm/UUnXa8zCx/VUlFDb+2acJamtrNAOtwGGfF7M4ZIFh1/NwWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xXvIFmGmDjWUxUKBhtLWhYc6nCN+3yIAmGwXgx4SQjA=;
 b=himA6DaGMhr65A5CyJu1kJbGfArlROGBf2nDlytk+zn7tYugBBJi+nverEIHFjBP35ZVAj9j7v2h7Kt0kWAF4i/JEGjd+5KD5mAnIZX6jJC9LQrv4CHJdTUNaIgKsXGuSsRP7x8d4ekaM41VK1+cs+adKeagqsAeTkwr3UsrdwqxeE+QUfttQWAskqWNeLB1GXSM1WUp2FC46AGY4jjcG+OGIWeiqhn0r2KLzfe8WoI0te1JoRhtKjZzlBJkWWTgIl9SxXo2sbnztgVnY7Jwd7WNB11sKFrph1T4wnPc+DeyUNffZ/o9+fjNTgxxZr0OIkj1D7vkF0dBjkVA78/XLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xXvIFmGmDjWUxUKBhtLWhYc6nCN+3yIAmGwXgx4SQjA=;
 b=QQYZZoBg9t+yoq6LVOwHHPW/Rxy43XSFnAYMGTwL3tGzZS4n1B1Gq4eHT3EkLFAETgY56qI+hvLAbgaggC6yEQNldKB3W8Z0TySy9FAJGVrFfq6N38Lv6g7lb54eCieHs0gKpknM10hVBOrJ3uI4tNywAvEh25xAkVdZp4OJNTU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by DS0PR12MB8294.namprd12.prod.outlook.com (2603:10b6:8:f4::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 13:08:17 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 13:08:17 +0000
Message-ID: <e37ba682-70da-4abe-97c3-46d6011a330d@amd.com>
Date: Wed, 9 Dec 2026 14:08:12 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu: Unreserve the GART BO before freeing it on
 bind failure
To: shyckless@gmail.com, alexander.deucher@amd.com
Cc: amd-gfx@lists.freedesktop.org, airlied@gmail.com,
 Harish.Kasiviswanathan@amd.com, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, simona@ffwll.ch, Felix.Kuehling@amd.com
References: <20261209-amdgpu-gart-v1-1-873601df54d7@gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261209-amdgpu-gart-v1-1-873601df54d7@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR3P281CA0120.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a3::18) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|DS0PR12MB8294:EE_
X-MS-Office365-Filtering-Correlation-Id: a3659800-f3c1-4c0e-8f1a-08df55f57d84
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|11063799006|261009223027099003|6133799003|22082099003|18002099003|261022105027099003|56012099006|261022075727099003|261021121427099003|10067099003|261026121527099003|261028144727099003|261021123027099003|261026140227099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: ygpdXiCnASfqTUxdCTOcgqF+2RsrB9gmn3BBiNuOzhN0J+ygdpd+AkEHh4tblMOOjR3But4CRo2DJLIkCwRUpnvLKsSrI9sMHXkKeHQk74FOR6EXMic+Zr2OjwVeopwA7uEIEPhhO+/IILvQVcipYeAlS+xxnyQ0WA9qMtGmJ4DGXmLguFSIfpUVQ915K6CcTot7BtL9/rXBF7ovpeRkuNTaxFo3peHh9hEcsfgMhnNEFEnxGD9JpYdkTiFBDdLrAgdSJC4Xu4YKbr6XP5oULrg3SFu/20sE65PHTyD14sAffesKc80gpOPIuKmCTEPKmUbdwsZZsW/dFMlZlxAr0nBFBJkeVPXjzYiSLTGKUHK6op/g/FOZuqDBsBWWiLQrbJ/5d5qsfpHtPKoy1fr5DyJ8tv5QBXgPxRX8DcipuAvTGrARkQX6rSy4ScaroQbN3pAwB40H32jk/686BMvHIEjla6T5mAV0dxH9aNkgxIWR5gtlE2dVxLAvqakOa0amgwcwyWiz6j8pQg8XngBwGP6kWEbTjZcqTpkIbOcnVchMjVngO/bWmkiFaov3LGUFM4ikFLxoGy5O0gpXZoPX3NZm18fwZDioQlSIVZyd+4pJoDo1BVO6p05/qmAeDdCio0zBlwAAHToBYlAdVQCOt1WXVqtv/87G3xxeDr9Nx/U=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261022105027099003)(56012099006)(261022075727099003)(261021121427099003)(10067099003)(261026121527099003)(261028144727099003)(261021123027099003)(261026140227099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bUkxQ044SHRCeEhsaytJdTVEKzRmMCtKSTZXVHZBV1VSdVl3T3ZWUEpNZjRU?=
 =?utf-8?B?RVpnWXhET3ZreXhNMGdzOEYwNTFkcGlrQlg1a21WNk4vWWZ3NCtiR2NIRzRK?=
 =?utf-8?B?S1BWTXIxbUppWjRPQ0FZaVpQNE94ZndxZkZvY2Jkb1VsUUlaSm9lQjU3bjFJ?=
 =?utf-8?B?WmtxbW4zSEZBTFBEL0dDQ05PcHlGYXBEOWdGcjVJNmtmVFM1V1F1b3VPKzc1?=
 =?utf-8?B?RzhuT3BDbjhTcytjRDNGdWlvYTMzZVFFK2N6Wkt5c3dUWTVlcTZyUnNENHdN?=
 =?utf-8?B?WGdZdngwcDhvaGRGSGNJWkNkbGRBdHMzdGswQXVOTjF1R3VGZ3JOWEcwdFM0?=
 =?utf-8?B?TkxiMGh6MVBvUmM3OVhiR2dNekJ1NzRsb2xuZ3JqRXhxQWs4OEhkY08rUEFJ?=
 =?utf-8?B?QlVpYXdXSGI5MjF6MHFOWGhoZWgwazM3UTBsaXVQdElVQnVVcms0emM5cjBu?=
 =?utf-8?B?bDlEWU5lWDZodTVLdVRnNko2aDFsdG53SjRhUXpNNmtTV3RnM3lRckMvWjZ1?=
 =?utf-8?B?RDVxbmVDUldjUEZtelhoa211b2pHTUZXS0lROE9zUURVVzlJQUJZdmcvbkZQ?=
 =?utf-8?B?NlIxUDJWVDE1NVgya1lXbk5lMDd3Qis1WUFTeWo0NUNseWh0b0RlS0dXV2Q1?=
 =?utf-8?B?aGtFb3BnME1VNWlwYzNZbGJYbmtQU0kzZVFPY0x6eHlhREtNaFE4T255Q0Jr?=
 =?utf-8?B?a242bEkzRm5rVDhTY1pNNGI2cTIrVGVLUUkzbEE0RnRQbXJxK0Zqd2xaVkZK?=
 =?utf-8?B?ajlka2wvTHYvRVJLeDhVdGhWR1pKaE1ibmNxcldjK1VPK25OYmFUZGs1ZW56?=
 =?utf-8?B?RFZPbms0QVRVWVZIZWM5T1l1RFRNT1VIUzJFNThpc0x6UDIvQ25pS0d4eEQ3?=
 =?utf-8?B?UExNdE5pQi9jbTJMbjd5cGROR29VQjc0cE96QlF3cEJvTUEvYUlUQlNYMDVO?=
 =?utf-8?B?QWVua2h2K0Y3TEd6dkVzcTE5Q29GR2pETkNWVXpuSEVTK1hNYk5XQVZ5aFlK?=
 =?utf-8?B?bmZEeStBc2JleW52ajRDTUtFOW55MHo5SGh4TGdjVU1KMTRJMGhaU2xyaERo?=
 =?utf-8?B?bTd6a3Baai9JZHlHNGlHZkNaU0paazl5WGVYQWI4cmV5QUJGay9nUlZMQ0NP?=
 =?utf-8?B?c1pYeFpQQk53aGo0UGtjeXNrZG8xRmRxS1lDZVBVa0NZb2JSd3o3Wm1ObUwx?=
 =?utf-8?B?S1JVcFlOVTlxMFZlTmV0ODJZa3ZPMWYrbS9ST2hEdzhSclZwYUhYM2xHeC9t?=
 =?utf-8?B?MjVhbWRuSmVydW9MMFVBcDIrRHdPZS9Xd2E2RittQ01QSDVmbkJwYngxaVpG?=
 =?utf-8?B?MXBuTC85aSttODRiaDVJd0dkZHpqWlhNUlJlMm9xZndsRUNWdDM0aDRQUDhC?=
 =?utf-8?B?Z0oxcWVDNCtLMWJOV0FDZlp1RHdGbkpoOHhuNlpwS2Fxdnl4NEpFZzBVK093?=
 =?utf-8?B?Sk1hOU5uUE5wLytmclpYREgySjh0MXZraXlMREJHTUdTeWw5ZzVvUHZpM2pz?=
 =?utf-8?B?MWRSKzg4S0lHUkRrK3hQUGMzRnZnYVhkWjN6MXFYVm4yMTFhRkc1MnRpcFV4?=
 =?utf-8?B?YS9pcmI0cEFRd3l5aW9VenIrMEI4MzVNekpkYmR2Z29lazBYazViVmtUSWlJ?=
 =?utf-8?B?azRreWNFdk5waEdqU0wvdWpMYmFGRnFnWVBWTGdjR2tCVG5iZHNETUJjSkFD?=
 =?utf-8?B?anRmb0hBSVJ5dDFVWDF4alJqWGwvWUdzL2V4b2ZGRnJIYVhYVjByTW9xcjdz?=
 =?utf-8?B?Y1N1TlBiZDJVVmxaVEFzL0dPVVFlYnUxc0pyeTBUblpyVEtBdW50QjdKMTVS?=
 =?utf-8?B?UGlFVU5xYWJ6YzlOOHhqMWRNRndYUEZxdXdLK1pRRnZjcVcxbnBrOHd0TlVz?=
 =?utf-8?B?ZVoxS3Q0RzNZRUp0VUNDSVhSUGtub2RmNTRjUVJBaGkzQUZzZFVISWM4L0wz?=
 =?utf-8?B?eEt0K2wweU1aSkdvcm5rY3B1NHhZNXdPQ3U2U1Y4Z1UxWlAxOFNCdk1Sek82?=
 =?utf-8?B?V1dscm9SRW1kN25oR29Uamw1OU5TamZoRnpWVEpvSzc3ZE1BQUVGb3Qza1Bz?=
 =?utf-8?B?RmV6MVR0Ny8xUFN3bFRyUXplcW5qeEpRSnplSHNaSmlmRUFSWGk1Y0VvL3BK?=
 =?utf-8?B?UjBDTXM3VUM4ejJsYjN4QzNYdkZBREU1WnQ0SXZzZkhRYjlpazEzOVJCUUYr?=
 =?utf-8?B?dDZxT1ZtR3ViN1lMZ2RiMWpmQk9NcjBKTmZ2L3lBZ245bXdkY1VoK1l4ZElS?=
 =?utf-8?B?TThHSFMvRG5Lbkc4SVFSV1VBWExTM2R4dWd4cjlPU3NIKy9nSFFQcHZTK2tW?=
 =?utf-8?Q?5hRZfkyfa8RT/Smsrv?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a3659800-f3c1-4c0e-8f1a-08df55f57d84
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 13:08:17.3192 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TmyxtHJ3zS9BL2UGDs+3dxEecyhiYbJNKkcXyuWvcYpGX1sH1lZov2/CgTOm7n4B
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8294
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

On 12/9/26 13:04, Suyuan Wang via B4 Relay wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> When amdgpu_ttm_alloc_gart() fails in amdgpu_gart_table_ram_alloc(),
> the code calls amdgpu_gart_table_ram_free() while the BO is still
> reserved:
> 
> 	ret = amdgpu_ttm_alloc_gart(&adev->gart.bo->tbo);
> 	if (ret)
> 		amdgpu_gart_table_ram_free(adev);
> 	amdgpu_bo_unreserve(bo);
> 
> 	return 0;
> 
> amdgpu_gart_table_ram_free() reserves the same BO again, so it waits
> for a reservation that the current task already holds. If the wait is
> interrupted and the cleanup returns, amdgpu_gart_table_ram_alloc()
> still returns success although adev->gart.bo has been cleared, and
> gmc_v9_0_sw_init() goes on without the GART table.
> 
> Unreserve the BO before calling amdgpu_gart_table_ram_free(), and return
> the error from amdgpu_ttm_alloc_gart() instead of reporting success.
> 
> Found with a static analysis tool and checked by hand.
> 
> Fixes: c9a502e981a9 ("drm/amdgpu: Allocate GART table in RAM for AMD APU")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---
> Compile tested on x86_64 (W=1, no new warnings). This path is only
> used when gmc_v9_0 puts the GART table in system memory
> (adev->gmc.real_vram_size == 0), and I don't have such a system to test
> it.
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c
> index c4c21dbbbdbf..b808e935cab3 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c
> @@ -200,9 +200,11 @@ int amdgpu_gart_table_ram_alloc(struct amdgpu_device *adev)
>  	adev->gart.ptr = page_to_virt(p);
>  	/* Make GART table accessible in VMID0 */
>  	ret = amdgpu_ttm_alloc_gart(&adev->gart.bo->tbo);
> -	if (ret)
> -		amdgpu_gart_table_ram_free(adev);
>  	amdgpu_bo_unreserve(bo);
> +	if (ret) {
> +		amdgpu_gart_table_ram_free(adev);
> +		return ret;
> +	}
>  
>  	return 0;

Please make that "return ret;" and drop that extra return above.

Apart from that good catch and with this change Reviewed-by: Christian König <christian.koenig@amd.com>.

Regards,
Christian.

>  
> 
> 
> 
> 

