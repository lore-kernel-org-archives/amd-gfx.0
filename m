Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C6F7606A33A
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 19:47:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=C7uIuDhG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F126F10EC87;
	Fri,  4 Dec 2026 19:46:54 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012003.outbound.protection.outlook.com
 [40.107.200.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9A89C10EC8C;
 Fri,  4 Dec 2026 19:46:48 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o8QbIHLQ0EURQVqsXBq2SCA4ufCpaZ8PtSYk4mIHGMjDje5AdwL29oJU05I6cgjtac2Cq4E38oKvuFaYtVCR3oARV2yh1s3vG1EY9+ulLdW6s/76Pm6V5seAXXEuNDmTTcDSolzx0Me5/GF3RE+LMXbeGdNvSZ01o4ANTOtSzt5qAKmRAqGf5Zs6TOHV0iappJvzgeY8+i5Mo3r0xMsLWF2X493TJdnNBPPxwZkFJsfNlf8hWjn9Zj0DD4iMZGOBP22MVQy68qnzbPu4HCsOdcO3JYnE/27isNgIPu8JxCQ7l45yVGVM+YJwriXLqephgDsCscuwOYk7mjMgCQRFpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LVOAVpUQgn69qJf9MSBycV/uFKBSJWfcCujdK1Aj6bY=;
 b=kbRzoIzn2dIib3J6TZ0zEew6mJRHGdft3e3hybu1C8bHnv9OzI2W+lrucUVxyXE/9ln22yy4Z+H3c/1nApfFDRXeMCbJnwQ/nXKKzxL81nZTJ+FOxptTzKMNmd6Ykvx6wdaplOG9G2Ur0/cYMURMT4lb7uzI7u6RthrBtByIsH2IJcNF0TRiCdJB3SYJXurNTDwvBKDr7OYG1qgLf1GSzKn84Bn1MB80vWPP1sooFt935yJM3cjN/9hoIlEPBOfumEkIEUlK+32tVH/v3TNs+qKRP4rmfQ0+kmszrnJCJmfcjns63+Ya4Q4+AYjjqB95sQCLWuf+QFPASIUPhJTDMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LVOAVpUQgn69qJf9MSBycV/uFKBSJWfcCujdK1Aj6bY=;
 b=C7uIuDhGVLE7um+7KEL6C4GhSZlWreA7dJuZ/ZV5DBgOzcZhc02xeZ9V46jh7gp0iq8Qc5RAvAJhLiSRgkFUK4bR2hQjSE3YqWaQviBbGenbZeT/TV/BCsRs+2LIq6IT+QaKkv6P34pDMIIkhYdXxirf1jBtOGhyfmN1GB8q8pY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CC6PR12MB857392.namprd12.prod.outlook.com
 (2603:10b6:170:204::17) by CY5PR12MB6552.namprd12.prod.outlook.com
 (2603:10b6:930:40::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 19:46:43 +0000
Received: from CC6PR12MB857392.namprd12.prod.outlook.com
 ([fe80::9e09:3754:6864:b256]) by CC6PR12MB857392.namprd12.prod.outlook.com
 ([fe80::9e09:3754:6864:b256%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 19:46:43 +0000
Message-ID: <cd279e66-dfc8-4521-96ed-5b36a4e62848@amd.com>
Date: Fri, 4 Dec 2026 14:46:40 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: drm/amd/display: guard NULL secondary pipe in
 dcn_validate_bandwidth()
To: Dmitriy Chumachenko <Dmitry.Chumachenko@cyberprotect.ru>,
 Austin Zheng <austin.zheng@amd.com>
Cc: Jun Lei <jun.lei@amd.com>, Harry Wentland <harry.wentland@amd.com>,
 Leo Li <sunpeng.li@amd.com>, Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Dillon Varone <dillon.varone@amd.com>,
 Nicholas Carbones <Nicholas.Carbones@amd.com>, Wayne Lin
 <wayne.lin@amd.com>, Ray Wu <ray.wu@amd.com>,
 Gaghik Khachatrian <gaghik.khachatrian@amd.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, lvc-project@linuxtesting.org
References: <20260914151446.94380-1-Dmitry.Chumachenko@cyberprotect.ru>
Content-Language: en-US
From: George Zhang <george.zhang@amd.com>
In-Reply-To: <20260914151446.94380-1-Dmitry.Chumachenko@cyberprotect.ru>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT4PR01CA0220.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:eb::16) To CC6PR12MB857392.namprd12.prod.outlook.com
 (2603:10b6:170:204::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CC6PR12MB857392:EE_|CY5PR12MB6552:EE_
X-MS-Office365-Filtering-Correlation-Id: c170c18d-0ac7-477f-cb45-08df523f5256
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|366016|18002099003|22082099003|261026140227099003|56012099006|10067099003|261102123227099003|261021123027099003|261026121527099003|261021121427099003|261028144727099003|261022105027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: kh6WMrlYSChV/nT55rYvuri/5/TaXxUMWpKCStKRDNWBnwEgO1NLhPCbNuSQUFHwhdHMC9JdoQOh7pqmx+ezXEuVr7wPLlzSjxTpKR092mpvo9Z7Yt7bOIap+3Jy5P7UJWuzGIbPLPe4jltUAt4zfeZSeAvvp9h4mkSeU12mW3hntmH143pfTaSA8XBR+eFdQSKiP7YvBIEgsjmccJNOCB8JJ16A//k+4WUnxT2A9vHwv+qLfRZe4DcBxz0OGwUFG32RBJtW5WOSdrycayS1gr5NSq2lrfMLqMCzTheHGLInR5nhcCESl0FQHmZk8QCvQY+S4GyO8IxY41kUttS5FDL1X5/EdfoU3oRSp+tdsLozyXfVN4B57L/NagWQE4OuWKYhm91HATSTiDFnaTqNSKcUYF3iDBlM9aHvEO1UIkHT8y8DWEJp3cRAhBLEo6XyQVFg2cuz773kbCQO1qtXlJcT9uS1YKnRFGQoml6jxKtmmSXHJQK89GZxHqq50D/1J+OLclf3uDP58yxmz++jOn7XqbcAs/ZcxflFrPwWcWq/ExmH2MN+WaxCi6MkF8WbkFrO2a9zFEn8pDyBvSul+zxJXeLvz/N2+ZczEcgvPRqrZbB/mMtS5IG8Bqyt2waJ4eeUwfjNjtVDyBYCu0heG67zVnLtXb/dPy2jX8yJ8wY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CC6PR12MB857392.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(18002099003)(22082099003)(261026140227099003)(56012099006)(10067099003)(261102123227099003)(261021123027099003)(261026121527099003)(261021121427099003)(261028144727099003)(261022105027099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SDVkK1NMMUtXbXYwMGZ3NG42bVErUndSY05ZRjBJT0lXM01aWkE0VEJ0ZHhD?=
 =?utf-8?B?d2o1eWFsVzVaT1JpcU9ZMjN6eFhLbUd4M1VlMjNEVElXemI5bXlPNW5YTUF6?=
 =?utf-8?B?NGVkTHJ5S0IrWklTMytENitWRlhpT20zM0JuMWp1bEdWVHRlREFnbDduZWlZ?=
 =?utf-8?B?K3JHc3FPa1YzOE5zaGNmYmhHVzUySTFON3BOQXRRYi9EK1k2SjRTcUVGMG9J?=
 =?utf-8?B?L2RtaWVES3ZmbDVieHIzQThuNzVRaFJZSFQ2S2plSVVmeExBOGZ5enJrb2Mv?=
 =?utf-8?B?dXRsMWVXYlBlanlJTERadDI1K1h5bS85cDgzdmlsdUZPWEJoTjF4ejgxY3U5?=
 =?utf-8?B?M1JKTHh5K1pjcXFRVm9KQ20xR25RVHdiQzVHU3crbnpoRHpRZXFZZUJHQVF4?=
 =?utf-8?B?OFR4bkpqeHNYeVZuOTVvOW10SG1QaUc4Z3NUa0licHVRbXh6anpDSVo2WnJi?=
 =?utf-8?B?KzVIN0pROGpmSzhWTW9pT2N4eEdyZnBLdnhEN2pyeWdOWTFwcHFpVkxsV1NB?=
 =?utf-8?B?M3p0Q1M0U0Z6disyTC9RUm5mN1lVbldIZVBIZzhuWjhReldZVkJyekdVNWEy?=
 =?utf-8?B?QzlRNitOY0Foams2SUJpbjJtNzk2TDlnVjczU3VpQkdCcnNpK3pxOGVJOStm?=
 =?utf-8?B?cXBmc3BSUEthNmIvOFRQU0g4R0JMVFhMQ0dhU2FJaHo3T1ZxVjFiU0Vmcy9T?=
 =?utf-8?B?TTliWTdIOW1PTVFsMHFZZWxsMDI3Wlk0WERKSjRKWjd3aEw5OWRmNU1KalB5?=
 =?utf-8?B?aEpDMXUrS3VsTVBBdjFJekRGMzRiamlNRDVxYzA3SnZMYkJYVWZCcUFTSTBZ?=
 =?utf-8?B?K1UrTEpMNUpOTmVad0tyN21xYmhJOXlOVUNDQkVHemp5R050aGpUOHErWmFi?=
 =?utf-8?B?T3hKOEllRUQ0ODU2cjM4Ni9aZVVORGtOdk93ZHhpei9ndW41VEJEZFNmN1pG?=
 =?utf-8?B?UGhBcEs0VitMOTdZdk5DQUIyMnN6WUNjS01vZWtkMFIxSW9PM0VhL2lNSXVn?=
 =?utf-8?B?UDlMUHBob3JXUENvd1NaQTB1TTVLbnZIblhCVllQTStOUmFnZ3UyOW01Sms4?=
 =?utf-8?B?cEF0clFzcks5cURDV0l6MTZaNVgvOE0zUnhpU3lmaytsMW5wNEFnS3BJYWgx?=
 =?utf-8?B?b1BHRUtWVmxUNVlUMkxpT0NHME5nTmV0NEg4UHhiRTNkanowTVJmMnE5VWw1?=
 =?utf-8?B?WWhFTUc4blJvZ1piQkppUml0NkxuaktSK2JoQXdzZm1mREhkSkhoTHYrNHhU?=
 =?utf-8?B?NTkvRTNYZW54MW5UaTNRN044RkdoYzlDYW1YaUhZQ2hLa3RCbmdCL215TGtl?=
 =?utf-8?B?cEZjaEdyWnpJN08zUWpyMFFuMDJaTXIzdVo2bDYzZVF6eU1zRnM0WXhOYU5H?=
 =?utf-8?B?UXlCYzZsaG4wTlBFWStNaExZYlliOHYzc2c4UE9ONUlyVEp3dFVJdloyNWRl?=
 =?utf-8?B?em1vRHpNMmJ6YStPM1U4SC9HTWNncVo1b09wK1h4SDArQU1DVENaalQraG9v?=
 =?utf-8?B?WEl4cGY3bzRhUm82OHd5bWRUYjRCZ2YzSGZsOFJJY2MyaWlmWjFDaXBDMld4?=
 =?utf-8?B?ZXg5ODZHdVJWd1IwcUtWRmRnazVhMllVUVAraTJ6N3MzTmovTHc2WGZLR0R6?=
 =?utf-8?B?VTk4aEZlK0ZzbldBZGt0MjJ1RU9vSWJVU3EvZUcwWTVBSjFacEw3K05BTWFK?=
 =?utf-8?B?aTE4NmpmNHhyL3E4YzY0WWlzQnc0UEhQamxROVE0Wi9KUmNaVEorWnVuMVYx?=
 =?utf-8?B?N1A1ajZFUUE4ZlZnRmxRcWIrNE5LWTFVMVlReWwwMFNTeEU5cWM2bG1vS3Qv?=
 =?utf-8?B?QThEdjV3SFpxSUw3VjB4dVRNVVV6MmM3Q2I0Yk1UTkQ4YXpGRnYzbVUrclpE?=
 =?utf-8?B?L2J2Q1U0UXYrcXFuVHd3aHNRem9OY2hldDFTNGFMbko5SEZDQXpEZFZzTU1B?=
 =?utf-8?B?bDl1VUg1TjFRY3lMVVhFR2JLcUpXdXBrQktIdFl0UzJ0QVNNMGNSNjBQcDlq?=
 =?utf-8?B?MU1iOWU2eC9XOHhWOWpmbU1jcDhqQ2VkQW54TWVXYmg2Y0JUQ0Nhdno1OTZS?=
 =?utf-8?B?UDcvTXdoMzVsN3paMDEvQW9BZXovbmkydUNoTm5sRlhrMkh5cG1HVDZNWmdw?=
 =?utf-8?B?eUI1NkpzQ0FqRFB4c0JDWStIS0EwZFJETDVwbFdOU3FGVkR0MTE3cnhYNVRn?=
 =?utf-8?B?cnZPUnVtazl3UHNuT1k1eHlhZC8zZkxsTVpVT2hQSkx4V1JNa0ZOUUY2bGsr?=
 =?utf-8?B?TEtIelNmRWtBZXNIT0c3RmVOSnRsQkdDVkV4b2pjTFMxRFV1SkpBbTBjdHBZ?=
 =?utf-8?B?N1NzMUMwZldmYzJHUnZ1M3ZYeGRGKzhzY2xrZVgzcVh0d2JIZTNYdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c170c18d-0ac7-477f-cb45-08df523f5256
X-MS-Exchange-CrossTenant-AuthSource: CC6PR12MB857392.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 19:46:42.9191 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tXTtJIlc9qEcskj4K5Ov+7hQUyXjyWC31k1rEhehjpNyfSje+hHU1tdqeNHQX2lyWi+EpVwq0HJR3kNixqce6A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6552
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 9/14/26 11:14, Dmitriy Chumachenko wrote:
> resource_find_free_secondary_pipe_legacy() returns NULL when no free
> pipe is available, but the result is only passed to ASSERT() (a
> WARN_ON_ONCE() that does not stop execution) and then dereferenced in
> split_stream_across_pipes() and dcn_bw_calc_rq_dlg_ttu().
> 
> The sibling resource callers (dcn10/dcn20/dcn201) already NULL-check
> this function's result. Do the same here and skip the split when no
> free pipe is available.
> 
> Found by Linux Verification Center (linuxtesting.org) with SVACE.
> 
> Fixes: 74c49c7ac14f ("drm/amdgpu/display: Add calcs code for DCN")
> Signed-off-by: Dmitriy Chumachenko <Dmitry.Chumachenko@cyberprotect.ru>

Reviewed-by: George Zhang <george.zhang@amd.com>

> ---
>   drivers/gpu/drm/amd/display/dc/dml/calcs/dcn_calcs.c | 6 ++++--
>   1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/display/dc/dml/calcs/dcn_calcs.c b/drivers/gpu/drm/amd/display/dc/dml/calcs/dcn_calcs.c
> index 61553e24d53e..de54807ade43 100644
> --- a/drivers/gpu/drm/amd/display/dc/dml/calcs/dcn_calcs.c
> +++ b/drivers/gpu/drm/amd/display/dc/dml/calcs/dcn_calcs.c
> @@ -1261,10 +1261,12 @@ bool dcn_validate_bandwidth(
>   						/* pipe not split previously needs split */
>   						hsplit_pipe = resource_find_free_secondary_pipe_legacy(&context->res_ctx, pool, pipe);
>   						ASSERT(hsplit_pipe);
> -						split_stream_across_pipes(&context->res_ctx, pool, pipe, hsplit_pipe);
> +						if (hsplit_pipe)
> +							split_stream_across_pipes(&context->res_ctx, pool, pipe, hsplit_pipe);
>   					}
>   
> -					dcn_bw_calc_rq_dlg_ttu(dc, v, hsplit_pipe, input_idx);
> +					if (hsplit_pipe)
> +						dcn_bw_calc_rq_dlg_ttu(dc, v, hsplit_pipe, input_idx);
>   				} else if (hsplit_pipe && hsplit_pipe->plane_state == pipe->plane_state) {
>   					/* merge previously split pipe */
>   					pipe->bottom_pipe = hsplit_pipe->bottom_pipe;

