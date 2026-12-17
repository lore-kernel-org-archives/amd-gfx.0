Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4086606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 09:51:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uhr/3Exi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8ECF3112EAB;
	Thu, 17 Dec 2026 09:51:11 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012060.outbound.protection.outlook.com
 [40.93.195.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4EA4B112EC4
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 09:51:05 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pi0Q2nwKvQ3SSc98BWas4bm2PapYk3kpFYyafhxpV2uoV5sbNr/5nfoWyowMBSlQ4rN45wUqdC7bae0sEMVf7v549ewaVD/dc33LhERV2YNxvYadPE26gye75fiEadcv3Jlx+XxNq5KyVjq7G+MS3ub6tJKAOP5wwD/dt3HJiY1N5j6UZg3XwRWBfaG/8QTTgpU2VJ3N6Y9+WSAW/Jfeouga6ts0H/Uv1CqCNrpfi7vMfBU/DU7LpCOU0hjNInddjyU+K2pMmlwdAq3rBHtjPFoFG0o9AFiGR34geltQjfGE+sq1tSzgI5ET/LXJMsVbGCJ3t18obetSHulvBZ41tQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7D2bo+jEKfYQ2OrvesXNs7EXKP6neTLd6IRYCPEJYVY=;
 b=V19B9UvVqHEgTyIi4us6PqVk9XAuwglLJLFZ3FM5M5oO7qj172sZzuu1Em/zVIFc+e4RWY4PnEdygWkA/rh7Dbnyl7EjysBcLeHXXCt4KpJ9QdLWIjrtKD+swagjI2MORom9Y92q1VCSatSJ8ntn45Rw9RyVXL7vdslURlmjt9eb6sKVD643pJRi8Ozqs02OKjr0nPo7YvWA8tyhEAb8++1fZseIV+o8OsR7LvQVOcDo2KWmo7YFrq1b0qGqRqRgT9eyhoVlEqBV9k/cL4heP4Zw8m7o/dOtMgyLsP4WjHujVz9CDqJ4LPedaBKfGLisqAuvLJlUIUj1lf2cvZxWDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7D2bo+jEKfYQ2OrvesXNs7EXKP6neTLd6IRYCPEJYVY=;
 b=uhr/3Exiffpxp2m79qq2KmvFX/Hgc6CfgXBkkYIMxxay8dn9dKM7J/FMgp0QGJ+MWVSwI67x8/AlHgzL2EFb0pX0omQDz7cFx8naFYCbwLf5hZGDuyzYBwsBYva6h6pdUnwNqwPrt8iSM8/7I5oQit2FYHwzwr9G5yRA2wKGOBU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by PH7PR12MB5735.namprd12.prod.outlook.com (2603:10b6:510:1e2::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 09:51:02 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Thu, 17 Dec 2026
 09:51:02 +0000
Message-ID: <358e0817-f858-4103-995d-74a7813e5f43@amd.com>
Date: Thu, 17 Dec 2026 10:50:58 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v13 01/10] drm/amdgpu: skip unused entities in
 amdgpu_ctx_fini()
To: Ruijing Dong <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com, leo.liu@amd.com, Boyuan.Zhang@amd.com,
 David.Wu3@amd.com, benjamin.cheng@amd.com, yinjie.yao@amd.com
References: <20261217035138.1031171-1-ruijing.dong@amd.com>
 <20261217035138.1031171-2-ruijing.dong@amd.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261217035138.1031171-2-ruijing.dong@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MN2PR14CA0016.namprd14.prod.outlook.com
 (2603:10b6:208:23e::21) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|PH7PR12MB5735:EE_
X-MS-Office365-Filtering-Correlation-Id: d19139f7-ada2-4f78-283b-08df5c234299
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|4143699003|56012099006|11063799006|22082099003|18002099003|260925021311599003|260925022911599003|260925021911599003|261026121527099003|261021121427099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: djuUzupDfi3KGOiVSPuc5iSboiKbCxTEHpQVK9rY/+HAOs0abgNyjPYqNCoo2EgVyH3O1Hh2e9fvUi9fnFU9s0/wBGE3cx5Wc5hDlNwUJE9T3b6gBgN+VrN/UY+Z40de506+BO1eAd3mLFt5NGcCfGutu5JIb9EmbksxUfYGvafE/LXCD6C292Tm2GMvuxzWtuoW/tKce0k9fnd57a1eSf9YyuViRsFC3OcfQaPxQqxyGRCNTwma1e/oWrFqLGwpxpXVevllguWS74zX+1hr01ryEiioTRUdUY04QPSNm5dXL9+Ws2RPIFnTBsiAcsSpMGWk7EGG6qJNHBKJJnWJSOpyWwuhFf5+y+kRcpOv2JoRWSBVuLp3+5CvyW/QviU5MCI7wsd52WNc7NhkvtTZGqKLDhxu/cVSu52DKQcTXXjPC3Xc8XB5wK0ADL6mVcbvsVTLHf1ymcQc5PoOUJnWAO9HbQTyOFp6h8k3W5+zHTcLOgGS0DTGrP8KKg2jP66S+KEncBPFRz3uqgvNDAO8RHXWmmBAhWqwJ6id0CnFQwBQpXH/HWk69N3a+1pbtdEaL6PfghZx53jpU1XVR/Rmxqmg1DGkhFy6fjTF1hI231GoJhyHHF1XFqywk288VjmmrMcmER7/i4xZZkffU6UqZGihfVJkJ6Aay0WXCrWQRYs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(4143699003)(56012099006)(11063799006)(22082099003)(18002099003)(260925021311599003)(260925022911599003)(260925021911599003)(261026121527099003)(261021121427099003)(261009223027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?K1FzLy9ITzYzMS92MlIxcTVEejU0U2hIVUI2c0hkQnJFK1phZ05QTXNnTDc2?=
 =?utf-8?B?S0pRZkY4VUdNb3lTRDZlVndWR3NxME5oakhuRHkzUlNVUWpPQXlnOHRqVkFT?=
 =?utf-8?B?dXRvYWhtdkdPK3hXUnROU3J1alJoV3p3YUJXb2dtVkZveWl6VnJ4NDlodjd6?=
 =?utf-8?B?bUlWWFBIQ1ZoOEd4NlZ4RzltNUFUN0dDczJ2RWxzWFNqWmFpMVVXOWhGYjRW?=
 =?utf-8?B?dzRTbWs4eS9VYXRoUHdNY2t5bWNxcEJFc3VsM1l4MFdiUXk4OXMvdlJham5w?=
 =?utf-8?B?V1NlOW55TVNPV2RNS0dEcEwzT3VOK1JGSXVTNU91SlpVOVdScU03NjIzSW1J?=
 =?utf-8?B?MWFJeHQwTjJoaWRiVnBaREowcW5saW0yQ1pYU3NCZDdseDVIZ1JwZDlhNG1F?=
 =?utf-8?B?TGY1OXIxbE9lb1kvNDFmSHI5QzVzelhDSnNqK043K3I4WnpWUStIYzN0ekdH?=
 =?utf-8?B?ZGM5blgvaGduK0ZhNEhiVGtidFhTZEYzeiswZXhBVCt3WXFHOEJVdkdXV1R6?=
 =?utf-8?B?ckJTR0ZjZXVqOFJnejFmOFJSaENDekFlc2J4WVpGd25CbHJ1aDRtMUNVY01T?=
 =?utf-8?B?eGZUR3BNMkhyOGFtM1JWcnE1L2VVNm1YeHcrTFhyS0ZTM25kak1xRTl0aGZP?=
 =?utf-8?B?a2hZQW8ybkdZZXQzVjJ0aTVpYjVBaHpOOU9BSmtuMU9IL0FBSVJZZFI1d2lW?=
 =?utf-8?B?S3NnSmRucEQ4TWRsTkpyTnMwOXJtd0tKUkRFN0F3RzV4Vzc5dWFYQm1uOXRD?=
 =?utf-8?B?MlFZQWVCV0Vjem5WaGt3Vmd2T0NJVnd6bm5oM0tsa1FhK1JyWnhnUkRrc3N1?=
 =?utf-8?B?OGpiUkpVbzVJd2RnSVA3ajNkcGZJZFZOMHpBcEpjTldFWWQxUHdrTjYzS056?=
 =?utf-8?B?MUEyZkErdE1RSEx3SndVMW04aVpZY0dIQTZsZWYwdHZrU0Z5S2RtQXJ5aFJI?=
 =?utf-8?B?Zkg3bmxsanFxK0FaNHV1bmpZTGpKOUpRUDY5WGE5L2RrU0xsbmJPT2pxSGFj?=
 =?utf-8?B?Q3RXTFE2YjEyWkR5NmpjYnJLcmE4WFJCUURsZHB0Qlh1MThURkpqU1h3SjN4?=
 =?utf-8?B?cDdhT0N4TzZkVUJBQko0dmhjNnN3Y3FzT2x3aVBXRy9DUXVnNUduc25tdTJ2?=
 =?utf-8?B?bjFnZUVFZDVzaFhueDZxV0ZnSGk3elJzbXk3aXMwSHlpa0UzS3hvc0YwNWZU?=
 =?utf-8?B?ZVhuVUlZbjJsajQzZTJTOTErdlE0Q1VpRkR0a3BjSzc1ZllkUThMdkZJSkZV?=
 =?utf-8?B?d0xZVmZSWE1ZRGU3cWVOK1M1WE8xSGxsVkR2MlZWcU5CdHhIMXNZM1FOVDlR?=
 =?utf-8?B?czNUeUlXNmVtQlFvdG1HVjU5TlNlU1ZjTmRQa1gydEI1Z3ZoNDRNMGNKNldY?=
 =?utf-8?B?by93ME1hNXE2K1lFRUlpZUp6UTVOY0tILzhxK1FoczJWKzNJbXhnb3dYYTNV?=
 =?utf-8?B?L25hdWZXaG11dkh6d25Za2M4WkpheVRJa3p2V0JqMmNHNk0wcDVUTWs2T1Qw?=
 =?utf-8?B?elJmY2Q2TkpnSi9pRjBuMmVvZm83QjVBSG5qVytXendxeXl4ZzJERmFnZTRE?=
 =?utf-8?B?OVlJWjYxbTZCZEdQMWVOM3pEY0VsMmZ3aXV1UGwrRWU0TVBNZEhJSnhheUxM?=
 =?utf-8?B?SURLYlY2Yjd5WGFhaGt5KytWVThBc2JxYlB5U3lmWjhlcHo5RFVOVmMxUlZ3?=
 =?utf-8?B?RUcrRGw5ajhUc0ZlMFF6SytidStvczRtUU1FQm8vdDhqMjBLcVRwZ1NmSkho?=
 =?utf-8?B?Q2hKTzJCNnUxeE1ua0pZOWx3b1FQOHB2ZHhXR2FvaDR3ZmczeldlekNxeDB1?=
 =?utf-8?B?V3BOM0xoeG5DUjVJMDRnZFFrenhWZ01HdmRlTVJyeWhiTXFYWjh5VHpMM1FT?=
 =?utf-8?B?OGFub2xNaDlKWW1zZ0xtVVRyTDNTT2FGaW9mZjlMcTA4ekl6dDBIc093eU1Q?=
 =?utf-8?B?QWl4dnVRYW05YS9ELy9kSnZXWGw3cjQ3THlLNmVpZjY3MWZyUVFLV2ZKOW02?=
 =?utf-8?B?dzU0N2F4TXBVY1k3VWQ5cnRjZDlIQkZZd2h5cmVYTDZCSlhESlhMc0lGL2Zm?=
 =?utf-8?B?Mk1wQVRzS0pvQnNYM2dZMW5QSkhOMDJMN2R6VUIweGVGTmVFQ3RqR0Q5d2JK?=
 =?utf-8?B?RXJjOStHcStnTWROclQ1Uk90TldocWxVemt0R2dHVk9oaVdkMUIzcXJJQkl4?=
 =?utf-8?B?ckt6M1JWTjNSUWJoc1Fqc3VjWC9pc3pnK1V6TkZPa3U1emxqMUNHdnNaRmVB?=
 =?utf-8?B?Y1NNNnJiMkFMYXRuTVM4V0dkZWNKZ05FRHRJaUk0cFJQYWtnTlFDb2xxeUFI?=
 =?utf-8?Q?PEHh98osZRGzo4gziu?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d19139f7-ada2-4f78-283b-08df5c234299
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:51:02.2246 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: S7g27NYH9KRkIdPzH49frHlyAmR0Td6wkvPS0ahjx6BWqdlY8qPbVSyAnl4uHHgW
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5735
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

On 12/17/26 04:51, Ruijing Dong wrote:
> A context creates its entities on first use, so most of the
> AMDGPU_HW_IP_NUM * AMDGPU_MAX_ENTITY_NUM slots are empty. Do not add
> their zero time to the manager: each add is an atomic operation.

Yeah so what? An atomic add is usually cheaper than skipping it with a jump.

So that is a rather bad idea.

Regards,
Christian.

> 
> Signed-off-by: Ruijing Dong <ruijing.dong@amd.com>
> ---
> v13:
> - new patch: the NVE HW IP types add empty entity slots to every
>   context
> 
>  drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> index 2f0349233695..d0d839b38578 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> @@ -421,6 +421,9 @@ void amdgpu_ctx_fini(struct kref *ref)
>  		for (j = 0; j < AMDGPU_MAX_ENTITY_NUM; ++j) {
>  			ktime_t spend;
>  
> +			if (!ctx->entities[i][j])
> +				continue;
> +
>  			spend = amdgpu_ctx_fini_entity(adev, ctx->entities[i][j]);
>  			atomic64_add(ktime_to_ns(spend), &mgr->time_spend[i]);
>  		}

