Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08492606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 09:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=diN00BLw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 98786112EA0;
	Thu, 17 Dec 2026 09:39:52 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011071.outbound.protection.outlook.com [52.101.52.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 36E2B112EA0
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 09:39:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SwGx+r01eZD4nt9z6EOLM+n9alcCug78QZ4YQuXWKZHdISMGy15fXjoClG6fs6hS+rsjQlQ9GCKge+8rJab/lGlYhcfXA0HvoiFxJf9Mm+0h7mAvwhqfCc41308HR2HfRABgQq4itI1mBo6wqU/ZauroR91aKgTYbl795FGGo2Amwx9wAT8FOvn7+ZhvLxxhGtpG0r1wEAklXtQEQYOqI6zj2lfdrZmKPnfEvmJp8VImizhRHdbLQeCS8sI+Ax6dXiLv34oA7F08QSydOvfzAZ4u6W7Fg6PqrI4+LBbMRHsRt+vBknUv6J9sXhlCvxowq9IQQLiV9VsplEzWhIfSIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p5+ZMgn/xvkWeDwqEUGZKRsyWYTpEao8HO4dVRfKVv0=;
 b=lj8Smtyfv1eLegGQ5A2wlC+If9DSBjKx1SNsspe9Bl0Q8qU8Md98Bbu2ccBqoZAOwnfLcGX3dK28UDcfCDvKHesIZvsHAAyVhkPekCf29yPX+rAxDVVE0l1+FPOuVktK00R4h14dbGFb3ZYBm77SjFoAwG9LH6/HdFewD3fML3B1qTnZVfujG5jCE+8AYIdERvyDr1b6PFIxFftfXhOuGqUgjwIx/YG7RmYQgyOu9OKgIdrTOH/HxgbKqYzDqdIg8/fvfDQRUBGGD/R+oxDPOuEOQkCcP0MxaC+bIPoCVreGwPAv15HErYR6m/f96lFGyCLJCLTKJX4KlE8hLoGR/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p5+ZMgn/xvkWeDwqEUGZKRsyWYTpEao8HO4dVRfKVv0=;
 b=diN00BLwNSkdLow6pSFA5zREJ1bdW3Zj1A4KFLQjCGnk6Hh2F5JiBYSghiGPn26fJJ7VLuAtplsj3dEUYAIxdYoamssYWOcU/xGTmWA2qRGAAEugf/n2meo+NvFVjFxxz06WYfozy7t1+z/8n9vIqRPNH+3hNd+UNeWwWqoxkuk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by PH7PR12MB6953.namprd12.prod.outlook.com (2603:10b6:510:1ac::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 09:39:42 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Thu, 17 Dec 2026
 09:39:42 +0000
Message-ID: <b3a9fdbf-4693-447f-b50a-6c67f72dde45@amd.com>
Date: Thu, 17 Dec 2026 10:39:38 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/amdgpu: Reject userptr BOs in
 amdgpu_cs_find_mapping()
To: Zakaria <zakaria.belkadi@inria.fr>,
 Alex Deucher <alexander.deucher@amd.com>
Cc: amd-gfx@lists.freedesktop.org, florence.schadle@ssi.gouv.fr,
 frederic.tronel@centralesupelec.fr, louis.rilling@irisa.fr
References: <20261216212923.29653-1-zakaria.belkadi@inria.fr>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261216212923.29653-1-zakaria.belkadi@inria.fr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BLAPR03CA0129.namprd03.prod.outlook.com
 (2603:10b6:208:32e::14) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|PH7PR12MB6953:EE_
X-MS-Office365-Filtering-Correlation-Id: b55385ad-cd0f-4cab-d03a-08df5c21ad46
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|56012099006|5023799004|11063799006|3023799007|18002099003|22082099003|261028144727099003|261026121527099003|261022105027099003|261026140227099003|261009223027099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: oYfw4VIqeuameo3Y30wAsziWT++6sDd1Br4Il+ntjbTWOkzA1vOIIVvNwxQzt8incBKfgWMvMlbkv+p1S0qL26k+6G/vVmdNig/6IgqznOYCFpQAmFuMsbf4eetBTToTYiPP5c+5VHfTtUlV9HdaOATcyG+l7cKe9M9eIjA+OdxqscCbMp0HHAHFnbJnbudGDkjh0iiVaguwW8OxKITq1/NU4TAV1PW2cotIcprOpb01B3nGz0vV3Mpxkepu1fLgutsMMClhU4WeWmeuUHxN2zJWUepBz7RgqrVT+P0fPT3Fy7qfNQQbEbO8DnuOa6fM0nNbDD19L7Str3FUruPLDNrWqGAKHxlna8ACG9H5a77Jlttk+cBp5+O3rHAa4HgtVfq4dfnaER/KdgR/pDzNmHWjL50O/ZB6icZy3CftEYQOEUBgG7FExNS+X8UUMlsFryWQOJ8T/NhZwwtqa/YBFYhFHvJ+PGq3QEqrorXyV9AhW212CVYq1ai0mCILg32wYc6c1GcFXBkuaGyirkQolYM+zBWEEW1T+pF9nHDWMEJN15C8g1o1tk4b6/8Ga979VYvDuSkFrkpiSOiLHMg/aKYct/E/2azbh/Sv59BUj693u09wd7j6jcSAbDD5L3zB
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(56012099006)(5023799004)(11063799006)(3023799007)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261009223027099003)(261102123227099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?T3BhWEoyckJGeHJwTXovUWVjL1k1Y3FQamkyNUM5OFBYNXppTmIwM1dkTWtK?=
 =?utf-8?B?dEJOYkh1TG5BakpDeFc5M1h5TG9sOUR2MHBZVm02TzJaVjZ0V01yc3hSV1Ez?=
 =?utf-8?B?WnRoemxNamNqVDZjUzQveXFUWWQvR0ZXejJwMzdXQUp0emlEbEJ0Q01qM0gv?=
 =?utf-8?B?NFg2bWlTMkpOdUxYdUljSUdWNE53TVZ0b3RDUE0venNOMkJGMjZhRVZLTG12?=
 =?utf-8?B?RmhxN25FektXK3p1Vi9weTdMaE9JV0dGUzJxMWpleHJodUE3V0R0UkYzSWJS?=
 =?utf-8?B?cXZwL3Q4cXU2ZCtDS3VvVVQ5Q0hOMDY5d2dDa2pEQ3JXUWdHcWJUNEQzQloz?=
 =?utf-8?B?WDluTE9QRm5YeVY3WXBSZTc0TTRtNlpaSVl1MlJydjFsNWl0bVVDdktkbUwr?=
 =?utf-8?B?ZW5IaHNLaFUycEEvZ3RLQndYVTNGRFY3Z1FPVWluQnFuYUt3anlYZFVYeGNW?=
 =?utf-8?B?T0R3L2ZxWW9nYlNjd3RBcDRkVW1vMVl4TlpENjg5ZXNjU0p5NzlOUWZkVXI1?=
 =?utf-8?B?VUg0VUhQUnZNdWM3ZUZnWi9ZZXpMQ3RPN2JRN0Q5UWdMZHVhdk9FbDcxRkRW?=
 =?utf-8?B?SE41dDlnd1VsVmRac3BGUDVvNUh3ZnZ1QlY2SVFGVmZCK0I0ejM5QmYxVTJR?=
 =?utf-8?B?ZjhOK1J1OVNEU2lQWEdWa1JDUGVpdkI4N1RBdURtalFJa0UvMXN2QmtPdUtV?=
 =?utf-8?B?L3c5RUZaUFhuYmdET0lLRC8zZGVmZzJVN1B6VVlrOHd4UTQ3WVJoaEkxbkNv?=
 =?utf-8?B?b1ZqeC9BYXlOQUxreno2aWlUTlU3R0ZrN0FvdUorSVEwOXF3dzZTZFFialNF?=
 =?utf-8?B?RlNCWjUyMTgvSkdtSytxZUQxNlFzYmFrelkxMmJiTUJEbDZQWmZCSlRyNTNL?=
 =?utf-8?B?K0dBOTBOVFdzTE84bGNBdVJlcVV6YzJpdVQ2UnFBM2dSREFUL1pnTXNCclRZ?=
 =?utf-8?B?WGY3MTJtcE1iN3poSzMwLzJRTmVxTS9DSndBQkdNQzArdlhtNzg2TUNMamg2?=
 =?utf-8?B?ekNqUGRuUXFtbFVCWjBEMVJ3ZUlhOHNtNnVVVVJERk1mcmg0MDdVd2dBZ21P?=
 =?utf-8?B?QUgybnE5UmpOYlJSRmlyS3U0Rlh5UjE5aUNjdnVsNDFvc25FNENXTGZPdjhW?=
 =?utf-8?B?SkVaMit3RUlYcWU3eGU3aFdpV0hxY24zY21YOFhoZk9zcXpxajZsZ0tueEV2?=
 =?utf-8?B?c1Y1am5QbmlCWHZST3FDUm5Lc2tSQnlvak4yK2EwQ0pocE1RU1VFaldrN1hD?=
 =?utf-8?B?NThuYm1rN29NTmRCdzBNUUN0dTdoR2pIUkVGaFlNMGNtRzhJUlhJNHdmOU9z?=
 =?utf-8?B?UUJtYkpIMEhKNlZQV3dUTzF2dDY3ODMrTE5jVWlET1Nmd0lONE02SFhneHZ3?=
 =?utf-8?B?Tnd3Y0tucCt0RGdtUGJHVXlKM0wxbHZBTUw4dWZpNUhmN0lwak1sUXVCWlV0?=
 =?utf-8?B?TG92c1JJd2RBL0VtVTYrYUc1NlRLbkdsMkF3aEU1RmkveU92bWl0Y1Z4NndF?=
 =?utf-8?B?Wm5jWlByNUdVUnpEL1YvcWkzS3ZjYlFacUo1dGhVYXpRZzFaa25OcGJOU3po?=
 =?utf-8?B?NitBdUphczhxNCtwcDJESkJuVlZZaXJNTUpOOVg0U1RxT3RRMG04WVJ1NkJa?=
 =?utf-8?B?emhUK3E4RENFN0dsbzhEVmIrdW9mKzFadDl2WWFaR3BMTW9BbU9obnFXMVFn?=
 =?utf-8?B?dmJWRUwwbFZ0M0ZhdmJrWS9zQUUrYk4xcnNxbzZxcW84NmZycXdHTFNUQktS?=
 =?utf-8?B?S1l2SDNEaEE4cjRsaVIzVVoyYTlEWWNHSXQ0ODFkWUtUcUJ3bThLeXpUSHFM?=
 =?utf-8?B?V3ZFeXNENXQxN1VoZ05JZ2VQZ0RjblB6WFF2VSs2ZkVoZ1dqWnRQQWloY1JZ?=
 =?utf-8?B?MWVhcGJYalBOSks1NFpRbW5oSlkxZGxyYnAvQnRTSkhBZFNEM0JxWWRYYTRH?=
 =?utf-8?B?SElrTnArdnFweDNDS0dvWWE0QURka3I3L2p4RG1TakhCdlNNV0Z3Z0VZdHlu?=
 =?utf-8?B?OTAvSElyUkU2Ujh3Q3gwMzhSMDY2aDZMNG1kbzNCYjlOcU1DblpXNVZFOXdK?=
 =?utf-8?B?L244UlFLSkhIckpFYUI1aUFCL1B6MUF0SE5FTEIzQjEvS2FpRFY1RVhtUy80?=
 =?utf-8?B?NGxvVVhOMG92MWxPL2ZOclRsbld5b09jTk9hWTYxVFNGVWFwZnZONyt2VWhN?=
 =?utf-8?B?ZVFYaHpJN2VoMDhlU25rMzNFMVo1blBCdE1MclM4RVY3cnB4YlFSY093K0Vp?=
 =?utf-8?B?ZmxKZ25zMWNMYWJlTDNMM1VjNUFmbmZtVnZFVStlRURFbzZFSTFhQmJhMWpk?=
 =?utf-8?Q?zCmVOtALAixycpBGgO?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b55385ad-cd0f-4cab-d03a-08df5c21ad46
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:39:42.2303 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gyB3orXdLTdN2ceV24dtfhNCEx+5AbSOKr2VndP6h7PviJKUj3UsZOSxKzGKLJHt
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6953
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

On 12/16/26 22:29, Zakaria wrote:
> From: Zakaria Belkadi <zakaria.belkadi@inria.fr>
> 
> The kernel must not write to a read-only userptr BO: its backing pages
> were obtained without requesting write access. On the second UVD 7
> instance (Vega20 only), the decode ring patches the IB in place, and
> nothing prevents the IB from being such a BO.
> 
> Userptr BOs are not supported by the UVD, VCE and VCN rings that
> parse or patch their IBs. Reject them when these paths look up a BO.
> 
> Suggested-by: Christian König <christian.koenig@amd.com>
> Fixes: 66c28d6df2d8 ("drm/amdgpu: patch the IBs for the second UVD instance v2")

Please drop that, this problem is much older. It is most likely already around since amdgpu exists.

> Cc: stable@vger.kernel.org
> Signed-off-by: Zakaria Belkadi <zakaria.belkadi@inria.fr>

Reviewed-by: Christian König <christian.koenig@amd.com>

Regards,
Christian.

> ---
> v2: reject every userptr BO in amdgpu_cs_find_mapping() instead of a
>     read-only one in the UVD 7 hook (Christian)
> 
> v1: https://lore.kernel.org/amd-gfx/20261216095042.253728-1-zakaria.belkadi@inria.fr/
> 
> Compile-tested only on x86_64, as I don't have access to the MI50 at the
> moment.
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
> index e552ee0..229d521 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c
> @@ -1836,6 +1836,9 @@ int amdgpu_cs_find_mapping(struct amdgpu_cs_parser *parser,
>  	*bo = mapping->bo_va->base.bo;
>  	*map = mapping;
>  
> +	if (amdgpu_ttm_tt_is_userptr((*bo)->tbo.ttm))
> +		return -EINVAL;
> +
>  	/* Double check that the BO is reserved by this CS */
>  	if (dma_resv_locking_ctx((*bo)->tbo.base.resv) != drm_exec_ticket(&parser->exec))
>  		return -EINVAL;

