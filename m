Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABBE0606A681
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 18:59:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iBc0x9m2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D21310E404;
	Fri,  4 Dec 2026 18:59:20 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012027.outbound.protection.outlook.com [52.101.48.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 46D6510E24C;
 Fri,  4 Dec 2026 18:59:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BHGAaUk4zujB9WCvqNXVK5GNo1826WD5s0Tq9bMX6NMC8B3IBT8DRE/Yg3OxE8TIaafcotbS5rEGVa8NlGe/p75HCwyqoDjG9ML+rGpSSwBH/aTwje13DP6oc3kMEFb5+Acpf7CpERWJ5lIWZSThaT24A4x1HYyeBjL1kNjSINzxhHrEEA7e1pVBxXcw2U6QN895iK9AXMQLtT/w1TKuj2e/6xFlI7/VT/kGNStuIBI8ekpE36VOFpcPrk0L9wJ7to9rxI8cBCxppnO2vwkIpKDhfY3dLpalUKZp3Pc1LYZw1D8ucGbtVduT6Irs3u8zdPdpw6sGPcPx4FGaa6+6iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M2fSvLpJIZNg213CIRnnZEJLREkMdE1+SWIKZpjUKD4=;
 b=opwTLaGsewNIEphcSySeEOt782vK0dUtnR2hvwQeJBrMVTYl34ovthTkYYYmOKgOwgmLaCV9tgU/qiQrP13ms67DlClWY/JV1lB2P+mK4Sv4/aCYz2BSaKxIKrJk0NC1Yi8eVIwIzHawtpgxBezcicu5U7sFPRnj/KVCLhrrHQ2uQysIloNq9OQDNu0R3uulYBIiP/MH45iH1MhVLSio3yRnN7iPT++4dLpR8Zd06TsTBf2nObS9JhBB/ZcexhUQsDHJLim+hHAroNhR/dc5vXE4gzO5IuoznrD9UG2XyNqG+fl6FuoyM0kzVVUzqcQhPmSCezuhMTGOrJAYdqwLIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M2fSvLpJIZNg213CIRnnZEJLREkMdE1+SWIKZpjUKD4=;
 b=iBc0x9m2w1iqHh7LqGUul5NDvAMnBEdUzGPvym3Tfmr73bIw1RLRP3nDyPS5JjJ7b1Nr9XTR2JrvuOnd0mONfgFHY1qzwQDRYHlF7EWgpUGOC8sIhe/SuNx2U2px9AYmmsS6eDbo6XtnWhBzIjFN3ocSJ1EOz8sXZq9ro+xoBWw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CC6PR12MB857392.namprd12.prod.outlook.com
 (2603:10b6:170:204::17) by SJ0PR12MB6808.namprd12.prod.outlook.com
 (2603:10b6:a03:47a::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 18:59:09 +0000
Received: from CC6PR12MB857392.namprd12.prod.outlook.com
 ([fe80::9e09:3754:6864:b256]) by CC6PR12MB857392.namprd12.prod.outlook.com
 ([fe80::9e09:3754:6864:b256%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 18:59:09 +0000
Message-ID: <775d5ddc-a797-4963-a40e-4a52374766dd@amd.com>
Date: Fri, 4 Dec 2026 13:59:07 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amd/display: Fix spelling mistake "pre-definied" ->
 "pre-defined"
To: TAKANO Mitsuhiro <takano32@gmail.com>, amd-gfx@lists.freedesktop.org,
 Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>
Cc: Rodrigo Siqueira <siqueira@igalia.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261121052444.1797470-1-takano32@gmail.com>
Content-Language: en-US
From: George Zhang <george.zhang@amd.com>
In-Reply-To: <20261121052444.1797470-1-takano32@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT4P288CA0094.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:b01:d0::22) To CC6PR12MB857392.namprd12.prod.outlook.com
 (2603:10b6:170:204::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CC6PR12MB857392:EE_|SJ0PR12MB6808:EE_
X-MS-Office365-Filtering-Correlation-Id: 3ecd3358-05e5-4b33-20e5-08df5238ad32
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|11063799006|261009223027099003|18002099003|22082099003|3023799007|261021121427099003|10067099003|56012099006|261102123227099003|261021123027099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: uw7i6aX2v+5xq9q228GFMhaE+C0GsI/n+fRmPl7JW8AAqxgeC45Y8d7ngJNqzzphDSLcnQiHUx3Z+GD69KkncPshJnW9wZ/TBAT+zi2/hvoH3lmhXdaC/nvmEtJRrY13EVPWdr3T5UmxpzcISJJKQkJo8tKi7cqLwrPXxymlozAPl8lBajjNxt5UuAWzX5Pl51FFo4OY2m1KcvZ0Tu0k+3jjPf/nec5Gku+G5z3ryZuMhnhhidlNAMuCtY4Pt3r3H8n0iHGcsq+8B0c9X4ghtTZlC0fOXs2zlTq7mlAlnuh45n5qUXOfyo/L1aIEI4avhavAVFPAZRCRSawUCvLnwb7l1LIR+cYqiK5wsNPjBh1q2t6qEdGdBiR4nOKj3c6WgRDCcda4sWJkPjWVs51g2goatjhYQcjvkZc+FW4l4zuIFWSg1qYZMrDT+sMh10zuZ3CjtaR38nksrJb7GqkpVgi9ox340rXkocFCHtjIVDsUEe5zTmeP+pr7sODfgslHo6jjd/c0SFrSI6Hji4luB1Foa9/IhxygWDvFHA4wZYpZ9AVwGjahtw5iGiTUZCXzOjbIRieM4088Nrp31Rw/xmBY/GaH9cR+RC0216XwyUhzlzwy2o/MjbYW2uEnmMy+ihJqv4Z10gquKSyJE1sqqcs7lUgbv4lHCVY8fICxs98=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CC6PR12MB857392.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(3023799007)(261021121427099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dkxnRVJ4SjJ5cUlSTEg3dUNFSTdMLzIvYVd4L0x2dFpSU3NOU0xYNFJudmw4?=
 =?utf-8?B?T0hHVzJyN05sMDhjZVorc29EVjZQNGlYRXkyYy9ZL0Q1dHViSmhlV3IrcTZv?=
 =?utf-8?B?SVFjbVFId0lOYnpyYWFpK0tDTTREWmQ3djVzdWJ4Z3laeTdqUlN0QWROdEV2?=
 =?utf-8?B?dVNGcWdJOWpNRnFzcnNsVXJ5S2lGRjViVElXcHBoZFlNZkZWeG9MNWVPWjl2?=
 =?utf-8?B?ZlZEbE5kTkRFb0VsRHNYTCtIR0kzY3pjN3RpRWhMazNTT0RFVlhyY1lqTXNB?=
 =?utf-8?B?TWppTDhWa3pEcVJsSFVlTy9NNEdxSEY1QmZaUzd6NXdQT08ySzdRWG5CUG1q?=
 =?utf-8?B?VmJrQjdaL2NoaGJjMndUMEJLZWxzVWlSSW5neUxUWENQR2Vudkg4bEhmTUZ2?=
 =?utf-8?B?TGFRRVpPVGhNRFpLck0rZ2RlTS9Jd20rbWl2OUdDOGI5TGowZW5id1hnMW0v?=
 =?utf-8?B?S1BpMG8zRWdxeFExbUROVklHeGtCUjZ5eWlsOUd5cHRycHBOckttS1l3UlRD?=
 =?utf-8?B?V3Y4ME9UMFgvbzMvYVJQQzlTcGV4VDlJYnJ3RDVQSFdwc290YzNLYzk3elBB?=
 =?utf-8?B?SnA2UWZjbDcwdFRTWmVGai82Tk81aWVOd2xobXNSR3k0MHJGVzdWOFkycDla?=
 =?utf-8?B?c1ZSTnQ3WlZlVjVVOFFnR1krR3diSktJUTdqM0xTcEJUZFhtQzJ6SmxtQWhx?=
 =?utf-8?B?U1Rnb2ZXSHF1UGdaZ1FZZE9aQTJMdXF0TEdVVEhGOVJGQ3NtRGRXR3dmdWgv?=
 =?utf-8?B?WTRzeklUN2M1ZzB3ZitxaEVZcWhaV202RnlDRjBraW9UbnJMcTUzRGFXdDdt?=
 =?utf-8?B?T09McWtISEN1LzBuYWt0NXNFdUhCVC9kdTRTanpUNjZNRVBnek5jWWV5MUsx?=
 =?utf-8?B?Y0xuTTBhT29lUndSN0sySGEraTU1Qm5ISmtmR0plb3FxRVI3NnFFeGNvWXU3?=
 =?utf-8?B?TTd6NTZ5Z1gzbXdsRE5HMkQrbEg5ZjlRUUZBaitpNnNuZFBVbnhQSktQWEhD?=
 =?utf-8?B?Smh2aXJlZkZsMGtKNU02L1pKOFRSckdvd3poVEF0NXNxOXU0ejZTSHJiMW9R?=
 =?utf-8?B?TERBSE1wOCt0cFNHYmV6OE12MGN4dnZIdjZMWmFqNWlnUE1CVWt2MWlGQlNW?=
 =?utf-8?B?amw2Q1NYaGp4QStEUnkvbE5KUzQzdzdxMkxack16TElxc1hRQnJ6WGZEY1gr?=
 =?utf-8?B?OURvdWF3WHUySnpwZ2tzbk8zMDI3N2ZjWkVLdU94eVlkUDAzemhES1NHeTBz?=
 =?utf-8?B?QXZ4dEVibHVMMUxvc1NkNkMzTmt2UGdyR0VWb0h5VXFUK29sMW5JS0U4NU13?=
 =?utf-8?B?OWg1a0FWVVlkWlNNRFBXbWp6MTJNQmZlb3RZdTJPaDlvUGhyejhYMVcxVXBn?=
 =?utf-8?B?WU5BaEVXTGgzLzRYbUtDS29HMWtOVXBETDA3Uk5LUkVVNWdoazdLa05sZlNz?=
 =?utf-8?B?WFRnTFl3cC94d0E3OVBwQVE3Rmc0c3pvTHZ4Qnk4VkRvOWpCL25Uemd6Wmlv?=
 =?utf-8?B?d3hCRHBCcWxPbGtJUkNTd3p1QlhaaXR0KzVQbVRHTWJGdG0xbm1EbTh4WlFQ?=
 =?utf-8?B?elZVdXdzeFFwdUREenhmaEFjRHptNTRLN1pzSnNEN1NtcnlhVTNqNmdlWTNn?=
 =?utf-8?B?SUhlaXJJKzZ0UTEySzU5SEY5amtGUDRXOG5EczErT0hPNHFrL0d6WjdvaTBa?=
 =?utf-8?B?c05IWDNwU05TejhIRVpBTnpoYndzalNEOVdkRytYbStUSGVJdHVkMVNXSU1Y?=
 =?utf-8?B?Q0lqQXgwbXpWbURaRVlXNG5oeVVvdmw5OVhmalZPcXQxeWpzUzBYRTdNUmZK?=
 =?utf-8?B?YjVtTHhRREh0Y3MrWjAvdWM5dy9BWncvSzErRzNTMXBhTW5VUmlMaTl6U3BB?=
 =?utf-8?B?U2N1YllyMXVxamlmdFJFYUFLNnZVa2MzNXZDMDg4c09IenlSbnIxNCtrRWpN?=
 =?utf-8?B?eGRPRXB6ZnMvQkk2Z2txYjh5UGl1L3ZzcU92U2FJdXJUcWZmc1RiKzF6czAr?=
 =?utf-8?B?Y21sWm5hMWIwK245VlBMc0hrbHA5NDhLWlhWWlFYL0x1OE5LdWhDTEJBNWdG?=
 =?utf-8?B?RTFnRGtKMkNUN08vaVYxQ3VFMmNhaHFSUUFTRndNRXo3QWFJcGs1VmVjYXAz?=
 =?utf-8?B?djI4SHhxYmdkd2h1RG0xNGdBcko4M3hPbm5Bd0NpL0wzNFMzYlBUMlM2L0xo?=
 =?utf-8?B?TTF5VlVaK2ZIa0t2RTNKWXdWeThzR1NkUXRRcS8zTWhZWXJYVmQxSUpWL1Yy?=
 =?utf-8?B?Vm15R3ZhbjJWd1JXWGxWdGtEK1F6WVZEZ0lhRFNicU9JYVY1QWtrN1NCZlFp?=
 =?utf-8?B?bGVzdEhYbkxrakpEN0RFWEMwUzB0SE92aVFxZVJXa3p1WmZlNFR3UT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ecd3358-05e5-4b33-20e5-08df5238ad32
X-MS-Exchange-CrossTenant-AuthSource: CC6PR12MB857392.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 18:59:08.8880 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 72ZtBVsBZsz4fQ/V5FvvsW+Uu6Wlkv7ERbaMxkKkdff7BHh/TvmeqeFaJlrsye486aLVt/46baGfvw/N7ovXYQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6808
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



On 11/21/26 00:24, TAKANO Mitsuhiro wrote:
> [Some people who received this message don't often get email from takano32@gmail.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> 
> Three kernel-doc lines in dc.h spell the word with an extra "i": the
> @dgam_rom_caps and @ogam_rom_caps entries of dpp_color_caps, and the
> @ogam_rom_caps entry of mpc_color_caps.  No other file in the tree has
> this spelling.  The @dgam_rom_for_yuv entry above them already uses the
> hyphenated form, so fix the three lines to match.
> 
> No functional change.
> 
> Written with Hermes Agent, an LLM assistant; the author reviewed it and
> checked that the change touches comments only.
> 
> Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>

Reviewed-by: George Zhang <george.zhang@amd.com>

> ---
>   drivers/gpu/drm/amd/display/dc/dc.h | 6 +++---
>   1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/display/dc/dc.h b/drivers/gpu/drm/amd/display/dc/dc.h
> index d3c484f45333..3492ff0af1ab 100644
> --- a/drivers/gpu/drm/amd/display/dc/dc.h
> +++ b/drivers/gpu/drm/amd/display/dc/dc.h
> @@ -250,8 +250,8 @@ struct rom_curve_caps {
>    * @ocsc: output color space conversion
>    * @dgam_rom_for_yuv: pre-defined degamma LUT for YUV planes
>    * @upsp_pre_scaler: Ability to upsample 420/422 before scaling
> - * @dgam_rom_caps: pre-definied curve caps for degamma 1D LUT
> - * @ogam_rom_caps: pre-definied curve caps for regamma 1D LUT
> + * @dgam_rom_caps: pre-defined curve caps for degamma 1D LUT
> + * @ogam_rom_caps: pre-defined curve caps for regamma 1D LUT
>    *
>    * Note: hdr_mult and gamut remap (CTM) are always available in DPP (in that order)
>    */
> @@ -310,7 +310,7 @@ struct lut3d_caps {
>    * @num_rmcm_3dluts: number of RMCM 3D LUTS; always assumes a preceding shaper LUT
>    * @shared_3d_lut: shared 3D LUT flag. Can be either DPP or MPC, but single
>    * instance
> - * @ogam_rom_caps: pre-definied curve caps for regamma 1D LUT
> + * @ogam_rom_caps: pre-defined curve caps for regamma 1D LUT
>    * @mcm_3d_lut_caps: HW support cap for MCM LUT memory
>    * @rmcm_3d_lut_caps: HW support cap for RMCM LUT memory
>    * @preblend: whether color manager supports preblend with MPC
> 
> base-commit: d0f871bfb831705d9f55479f5b2b40f636ea7b16
> --
> 2.53.0

