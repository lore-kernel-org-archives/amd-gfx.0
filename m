Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59E9D606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:48:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kqYfDSIW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB59210E8D2;
	Tue, 15 Dec 2026 08:48:03 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010060.outbound.protection.outlook.com [52.101.201.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B391710E8D2;
 Tue, 15 Dec 2026 08:47:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DJ/8D5sxm481MxqVWNPf3wjmBPlqdjd6Khl7JVws/JBvLZ5FWUkpMXesO8kqIjLWzX31ztQEqOtEupfgpuZuBE801BBPpSlZzEYfZo5x+7HXmeP8nvtK3/ZsQUEJrgF/poRjPsFuc3jOkLk/v/06iCFDlLgtyd/o1uC3UMICsbu6DcslO2MIorbWl/UBo4QifBOEihx+FTJ09+AqC1eF/jeTbwcxhUl/aX6OrR5uS8hOjnu3Pcc3mdeZjHn2gO7ujrmXdhmkJXFMtG9LXwxbd2svuZCwJ+REMHizT7sN0UewW3osHdkcC3RefJr2vS5Sw5Kq6luc1cj4+ZAgESK/Qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ShLzkTRvntZEFEsR+ZOfTwrqIRWZJjiWTz8VrDFJR58=;
 b=nuX6msvpbCVcY78Vo0erAsCu6G0HoXWRNOKlK+DyxCTPCiwMmIsOPtLoVjGQc8KqfaZtUylYML5CjyBSFNo1APdg//NMAJpXHhw+jmjg1r+/OPiHr8MYyb0x3KhWKDx/DggBysJ7WS30jf9nBXZxO/zFsM+KpZstSYG1P953Lq6ojf5LOWD1kpcpN87+lV+6zMowAd8UunHwBgyDcJAV/vo3rNhbSoBX45+ku/xf59q4vK2lmZwtRbjWXLCm4YCtKSd7G5x/gWNYq4zdyXeDiwfpU0nW3FDxxY67NhwvFbbLHkjAyyZ33Po6LJSLuT3wLrPvUvprS3u37JCLM9VD+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ShLzkTRvntZEFEsR+ZOfTwrqIRWZJjiWTz8VrDFJR58=;
 b=kqYfDSIW/qCqZvDdcK23EK/5DdgSiTzpC0OxmEm62t8oQBgz3OndM5gRQE47XOFQcSJ+tA4rQoDCbdkQBrC3d2kJuakGLDIQFyhk7xdCpmiAdRtNSBRIFFS33fU7GkfTstd6sxW1NKv3ohsnJFp/QfvlE2bNdtrdBH2eTL0fQvA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by SA1PR12MB8988.namprd12.prod.outlook.com (2603:10b6:806:38e::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 08:47:52 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Tue, 15 Dec 2026
 08:47:52 +0000
Message-ID: <f64c8ed7-a697-41db-9643-99ee0511a647@amd.com>
Date: Tue, 15 Dec 2026 09:47:47 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/amdgpu/gfx6: bail out of TCC setup when all TCCs
 are disabled
To: Danila Chernetsov <listdansp@mail.ru>,
 Alex Deucher <alexander.deucher@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 lvc-project@linuxtesting.org
References: <sashiko-outbox-265653@kernel.org>
 <20261214231812.1581194-1-listdansp@mail.ru>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261214231812.1581194-1-listdansp@mail.ru>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0073.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ce::13) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|SA1PR12MB8988:EE_
X-MS-Office365-Filtering-Correlation-Id: 81ac7d14-e3ed-4d44-3f13-08df5a881a92
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|6133799003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: eF8CnvXMBaPeUoGdeJGRcNBV1/kYZQMEnrcKnZenAcOW9aDzKIJO0SnjYic8orHXSQFtZePh0DxS6vdXC+ipVUYuHkvnSTOAhH90GVlJnHv9rjeC2bfR9pcpqxPxI+urawE8eIH8h+ZjDuf+SJRAvM39Cw6+MSGo4OBSltX9zH+rMFoU9OBxVP1zUS/x7KjXL3TvBdxwOR97NmAVMVU0Kd4tlpdfOckVW8Y2zkMt5KuMbx6/gfnOmS3AqXHeKyau49mhOPqmpzhS1pFiQxQk9KfyQMCOUBokPnIXzGMH4wleo//Zhtpmvmj/gDz4oR3/Wfo6+df1AXYdOmio8zJ7Kjar/XrBVDD4FYFvYvuzn+1L6H8te91bGSDjn+aRR1aVbLvmQ2eP4cwXrW0cdkPcKySDxzUeRenzaYh1Ele42yAVBkAPuvkRQw/2TcKMz1oafLQ1lERXk/yRDZAzzTecfw+tVMx5XCpjL/w/7nTrPWFCRH2F3kRovS63VRJvEmxi1lsbb3FgEnKrSntgYQmoA9FKp4uSZCDWdraVZOTZHQjlrxRttv9/XZrURUXbM5PZnwt0w97ZCAmoUSIiysqxNyLXq5AeL1hG5E4RHiFECscbxeWEGAbLVogqfOafIq6SIbwf4/4f3bVbSGdglGn41nDGEOlNhDurATrNINQ1imc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(6133799003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?d0pPWVZDTXByL2FmaW84N1Fpckp5SWZ3SWdTRjFzMXhTVEcyYjh6S1BWeWIx?=
 =?utf-8?B?SkJ0dTM5SVJoZUx3c3ZkdU5yQndkL2xUVXJYejFTQzhoaFB5ekpGR1Y0dFJ0?=
 =?utf-8?B?RUMzbjdpajl1OE9MM1Q3VTYrdnl0c1hBcUp6UTVCTUtGdkFXdzFSZFFiTDBC?=
 =?utf-8?B?RjFmTFhGUEtuYTRDRW5Qazd6MFdQc3lHSHkwV0hOWXBxN2RQK09hWldjZFZP?=
 =?utf-8?B?T2MwUlo2akxxUHJPWTh5cnpHTStmR0g4MjFvNXh5YWVDMWVIL2gzU2ltY0RG?=
 =?utf-8?B?eWN0OUZ3eUtrcHJPeW9hM3FlZ21udHVjUlRmVUluMm01OUFqZS9ZYWE3eS9H?=
 =?utf-8?B?bFBNNlNkQ3FtVHBocGVleHRWVGdNRDRXUSs1ZTlaZDhRUnU5RzdNNXNqT213?=
 =?utf-8?B?Sis0WmY0bUJjTFp3OWc2QVhtUEdaL0NwTjUyUzQxdjk1Z0dTRE1HcTk2ZEpw?=
 =?utf-8?B?Vzl5S2xyRUhxdVhwVjY5VFpBcnR1QVF1WkJHNUxvSjVTRmgyRGtWNXV1Sy9j?=
 =?utf-8?B?VXB1NUp2bW9nUURUc0NIWUR3MXJYdU13UzVsaW5Rb0hwTEtZNGVtajJ3Uk9m?=
 =?utf-8?B?d0FKcHd4VWdKTXdtN2xmKzVsNG5acXhZU0VoU3d2MmNhWmREMld6Nk4xeFVD?=
 =?utf-8?B?N3RiMGZnMDBzZXdldHNZUWFFYUxGUUYzUEdqVXUzK0pPWmFyVkM0VTk1dmc3?=
 =?utf-8?B?cUcvekI1RndKMVRHczRxS0EwRGZYWVJuL2I1ckFFYzFacXFTeVJ6YVBaUHVw?=
 =?utf-8?B?ZWJ1MlRSTGR0SDNBRXpSL0pEejBQOVA5Q3Q1dlorQzROQTUrOUZsTE1ydXhp?=
 =?utf-8?B?STd3SjdGQmxjM1ZmaExWMjJScXo1NWlwY0FIU1VpL1d2V3BkWkRVczhpNVlu?=
 =?utf-8?B?d3hxZDA0bGFEblRDN2s3ZTJOWmZZR0E2R0ZMVkRPdU9oZXhESzhaUm1tUFlT?=
 =?utf-8?B?VlV6SWl6QkNEaU5RMmZKVk9GNUVTeCtOb0ZBVFdOd2JnSTFFdy9qK2FUajBq?=
 =?utf-8?B?WlArVVpLZlhvdzhkN3NmTWxLSFR0Um1MMU95YXF6OUZSbnRzbmt0L29DdmFM?=
 =?utf-8?B?YkREYlkvZVNNU0RvVkVydUQzQWN6NHNVcW9VVkdvWmFGUnBuVXRVUHdKaHU3?=
 =?utf-8?B?bG1RZ3BqMW9PaVpQRVRpTzdFSkZ6VUlScGdSS0tkUFd3ME5UcjErNHFGRzZQ?=
 =?utf-8?B?NlR1Ym0wMEYyZFlmalFkUE9kd21yekdVb1VZN1FNVGZUZ0FSRFhZOUI0RkV0?=
 =?utf-8?B?amhCNTFrYWh2ZE1KY0xrVU1udkdmZlRPQThBLzQzeFlrTUhnNEZxUGdCYzNx?=
 =?utf-8?B?cHJWbUlab0l4ZXNhQnhRcFRyL1pvQm02aFN5M1l1QVV5RVNUYzlHdkVvZmVK?=
 =?utf-8?B?Sk9ZUjRlVy82ekc3OXpqeFQ5QmFkZVRLMU5CcktLa0dXRU9XMDYxcDd0Wmkr?=
 =?utf-8?B?MkdRVlp2dmF3RXZUUEM3OWVjUmE0b2REN1FtTFkwL0dtQTVsMmtPNHNFOFVz?=
 =?utf-8?B?MEJNYlZNcHJvMW14UE05WWlZNnNUcEs5NXFQS3g0MFlmNHJjSzFUWTBBc0xB?=
 =?utf-8?B?UCs3V1ppbGxMdkQrVHk0M25OaE05c3RhQWRuMi9kSjFSSG5rMlRpZUtFSzR5?=
 =?utf-8?B?WC9jQTQrL2xKdjF3TzZCNkpCZ1NJZGN1cC9sU2djLzBTV1UxMnYwZldOM0hY?=
 =?utf-8?B?R1hxMVBaVm1OSjFMcmV6UzJBQ1F4eVNOWitpQjBEczJkcjVlZmUzc2tkbWNa?=
 =?utf-8?B?RXMwZU9vTitSQkNTaVNXVDRMRmRKWVVwY29VeGV2Ynkzczk3NFJSOFZsVmxF?=
 =?utf-8?B?YzJOR1NQanlTVE5sb0V6aDhPYmt2SkhFemc1NmJIM2JnaG5RZGhOcWpBYzNa?=
 =?utf-8?B?d3R1ODMzNGNQdmh0cmdNaVNBSFdqL0EvL0lDOEt3TUFBL01mbVlWb01ac1lY?=
 =?utf-8?B?dk5EMHVpWEI5Z2RCNkJNTGRoejVya0Rvb3EvL1liMGFYUGthSXZiM0VjSVRI?=
 =?utf-8?B?eHhxNkxNMjA0VU9PRndvUDhQbXllUU5oNmpVY3BCWWhpaXp1bnJnSXZiYmx6?=
 =?utf-8?B?L3RyS0Iyb0NCNVVRVEFGazl6bnhtcDlGeXFmWTM2cmlDNklod2dEVEt6Nnc4?=
 =?utf-8?B?eElUZ01ydTN5TEloQVdtb3QyT3ZiZng5bk9lYWVoWThwRkZZL25kQ1hTMGdJ?=
 =?utf-8?B?Tno1QW5qb1N2MEl6Rkd6T1hobkloSnl4QklWOHg4YVZ0b2srdHRpRUVzN0lN?=
 =?utf-8?B?U0M1L3M5YitOOEtuZHJndXl4R2JtS25ucGorY1FQUGxpQWFIMm1NRXhCbjhC?=
 =?utf-8?Q?YtRmDyoCgO/07MAwX4?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 81ac7d14-e3ed-4d44-3f13-08df5a881a92
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:47:52.0468 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /BediBTbTOFN5DkkMvWU/E2Wr+QafNg47Af537EWElD8+8IpCvs0FMw5+y3qZN7M
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8988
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

On 12/15/26 00:18, Danila Chernetsov wrote:
> gfx_v6_0_setup_tcc() programs TCP_ADDR_CONFIG.NUM_TCC_BANKS with
> num_active_tcc - 1, where num_active_tcc counts the TCCs left after
> filtering the TCP_CHAN_STEER mapping with the disable mask read from
> CGTS_TCC_DISABLE | CGTS_USER_TCC_DISABLE.
> 
> If that mask covers every TCC, num_active_tcc becomes zero and the
> unsigned subtraction wraps around. REG_SET_FIELD() truncates the value
> to the 4-bit field, so TCP_ADDR_CONFIG ends up programmed with
> NUM_TCC_BANKS = 15 (16 banks) while TCP_CHAN_STEER is zeroed and every
> TCP channel would be steered to TCC 0.
> 
> The preceding WARN_ON cannot catch this case: when every TCC is
> disabled, num_max_active_tcc is zero as well, so the check compares
> zero against zero and the misconfiguration is written silently.
> CGTS_USER_TCC_DISABLE is writable and not under the driver's control,
> so a fully covered mask cannot be ruled out; a failed MMIO read (all
> ones) produces the same fully covered mask.
> 
> Bail out early when no usable TCC is left: warn and return as soon as
> num_max_active_tcc is found to be zero, before reading TCP_CHAN_STEER,
> and return after the existing WARN_ON when the steering mapping
> references no enabled TCC at all. In both cases leave the TCP
> registers untouched, as is already done when no TCC is disabled.
> Record the disabled TCC mask before bailing out, as it is reported to
> userspace through the AMDGPU_INFO_DEV_INFO query.
> 
> Found by code inspection; no affected hardware was available to test.

Well that check is completely nonsense.

When every TCC is disabled by the HW is simply unusable because a major HW block is broken.

If you write zero or all bits set into the routing config HW register is then irrelevant in the first place.

Regards,
Christian.

> 
> Fixes: fe2b84f9228e ("drm/amdgpu/gfx6: Support harvested SI chips with disabled TCCs (v2)")
> Signed-off-by: Danila Chernetsov <listdansp@mail.ru>
> ---
> v2: also bail out with WARN_ON when num_max_active_tcc is zero, before
>     reading TCP_CHAN_STEER, so a fully covered mask is caught even when
>     the steering registers read back all ones; use a plain if after the
>     mismatch WARN_ON to avoid a duplicate warning; document the
>     failed-read case in the commit message; reword the fallback
>     description and tighten the wording.
> ---
>  drivers/gpu/drm/amd/amdgpu/gfx_v6_0.c | 12 ++++++++++--
>  1 file changed, 10 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v6_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v6_0.c
> index a5553d181d97..5fa73600b1f6 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v6_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v6_0.c
> @@ -1621,6 +1621,12 @@ static void gfx_v6_0_setup_tcc(struct amdgpu_device *adev)
> 
>         num_max_active_tcc = num_max_tcc - hweight32(dis_tcc_mask);
> 
> +       adev->gfx.config.tcc_disabled_mask = dis_tcc_mask;
> +
> +       /* No usable TCC: leave the TCP registers untouched. */
> +       if (WARN_ON(!num_max_active_tcc))
> +               return;
> +
>         /* Each 4-bit nibble contains the index of a TCC used by all TCPs */
>         chan_steer = RREG32(mmTCP_CHAN_STEER_LO) | ((u64)RREG32(mmTCP_CHAN_STEER_HI) << 32ull);
> 
> @@ -1640,6 +1646,10 @@ static void gfx_v6_0_setup_tcc(struct amdgpu_device *adev)
> 
>         WARN_ON(num_active_tcc != num_max_active_tcc);
> 
> +       /* The steering mapping referenced no enabled TCC. */
> +       if (!num_active_tcc)
> +               return;
> +
>         /* Patch number of TCCs used by TCPs */
>         tcp_addr_config = REG_SET_FIELD(RREG32(mmTCP_ADDR_CONFIG),
>                                         TCP_ADDR_CONFIG, NUM_TCC_BANKS,
> @@ -1648,8 +1658,6 @@ static void gfx_v6_0_setup_tcc(struct amdgpu_device *adev)
>         WREG32(mmTCP_ADDR_CONFIG, tcp_addr_config);
>         WREG32(mmTCP_CHAN_STEER_HI, upper_32_bits(patched_chan_steer));
>         WREG32(mmTCP_CHAN_STEER_LO, lower_32_bits(patched_chan_steer));
> -
> -       adev->gfx.config.tcc_disabled_mask = dis_tcc_mask;
>  }
> 
>  static void gfx_v6_0_config_init(struct amdgpu_device *adev)
> --
> 2.25.1
> 

