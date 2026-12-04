Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 904D8606A32C
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 19:04:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=e+a9oH+G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 29A5210EC57;
	Fri,  4 Dec 2026 19:04:14 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012068.outbound.protection.outlook.com [52.101.48.68])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2757410EC57;
 Fri,  4 Dec 2026 19:04:08 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZHBcJOFnceNKWYJz84B8ORYE72Yzl84jJREcCzEsinHnLsm2x6uF3zBCGijVile/c+uhIboAUpm5DbgOmCluAYb2oAbVM66A4Mj8Pr5K6rjJZebw/XJ/IgU/RJuXsFK+M3NoEKjH4Ql5DVTjBAeZOv59B+VVijNy58/PlaPtd4Qe9DCFy79Ren7QZYZpbmw0c/F6caWsgE4OF2VGwJMfjjzCtXLIEu5ovUQ0bMjbpvOTrSr9yLL3++HMYjqqZvaqfC3U2+kOkbkhT/x4Vjov+1lOEz9FTrVOfcsGGO/FLag38kYxgQYlxoHKLydeoWynv7oS4iYOnnSHS88OzevG4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6aJRXjtcXFYJ9FHC4UApyWlx9mXgmWzRCFvyghAL4as=;
 b=PNnfAihcsUOz0KeP0OTEaUNmt7GjVGAenmvhPg3RaVcu/L7T5NmX64PYu8UHgxH6grTXQl1DvMIyTkldIHnZS6CLoVbzvnnMxGqCsxSKexZVkVE15JGYeIKk4Bv+dj2BebQLBZs5irZUFtpdxOgnowUUVfIy500qBbojPDbwaAG76Odt8Wy9UmMXPKmtj7K5OAPKKgYmAIEDHE+fizyghqVymeXWqRW11M4Qpq8pzw2ch7Mmo7XleE2kaiSm06ZfAbzQqG+oB9KO7bEFr6ETxgZ/MovNMr1XAjAOWfaJr2pQoecrrVi4uJ8J3YSBnQu60+I+wU2B3w69BsVZWaU9hQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6aJRXjtcXFYJ9FHC4UApyWlx9mXgmWzRCFvyghAL4as=;
 b=e+a9oH+GL6ZEf06VD2i7Kt4IEhWXmHwTczzeZqsa5zsReuBKlfgmjRAmIHfaN+cw/+45wKG+4cgu25HMSSqRwwHmGUuLld9hBA8Y8vfqhfzes56/PlMrRMSYBOwEN6R3RLJkbwO7BaERd9QFD0t06HSBOO5hLARhZRpwPZ1OWMU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CC6PR12MB857392.namprd12.prod.outlook.com
 (2603:10b6:170:204::17) by SA3PR12MB706199.namprd12.prod.outlook.com
 (2603:10b6:806:53c::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 19:04:06 +0000
Received: from CC6PR12MB857392.namprd12.prod.outlook.com
 ([fe80::9e09:3754:6864:b256]) by CC6PR12MB857392.namprd12.prod.outlook.com
 ([fe80::9e09:3754:6864:b256%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 19:04:06 +0000
Message-ID: <e15f3b04-77be-41c2-af01-84d2e6a38425@amd.com>
Date: Fri, 4 Dec 2026 14:04:04 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] drm/amd/display: Document the union in
 dc_probe_status
To: TAKANO Mitsuhiro <takano32@gmail.com>, amd-gfx@lists.freedesktop.org,
 Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>
Cc: Rodrigo Siqueira <siqueira@igalia.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Thomas Huth <thuth@redhat.com>, Weijie Yuan <wy@wyuan.org>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261123122226.4101191-1-takano32@gmail.com>
 <20261123122226.4101191-2-takano32@gmail.com>
Content-Language: en-US
From: George Zhang <george.zhang@amd.com>
In-Reply-To: <20261123122226.4101191-2-takano32@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT4PR01CA0228.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:eb::17) To CC6PR12MB857392.namprd12.prod.outlook.com
 (2603:10b6:170:204::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CC6PR12MB857392:EE_|SA3PR12MB706199:EE_
X-MS-Office365-Filtering-Correlation-Id: c9692693-7b53-467f-6399-08df52395e4a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|11063799006|4143699003|261009223027099003|18002099003|22082099003|56012099006|261021121427099003|261022105027099003|261102123227099003|261028144727099003|261026140227099003|261022075727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: Aj5OznGK6nXl5eZTTS4CI9yMLa5wVrKPMXU25IuWa79TOPF1DTI9Ys4A20Hb66PPkaznKRe1VYf+Zx96OAwxJLk4zVZwdX1P2iTwdxFyqf6k5LxeuBgy/dd9SS3MJRPWdpLko8g1gWf2ojZdUZjfc5QRZhZjYSVpug9syp5HvTlDE0a7jnw3Ft+yEbwffjLpao+QTseSuXuGjjRW7I0sH1U0GeicBm8h1nUsZsRaCM0BnNt4IBURrG2WgSQgF21rX5fmqXZ1U1J6frjXNJ3nQiety8qgENvQbqWT1DuzM1EI52La265hy6tozp+Q2BV/WELB85vf6nWpdX983OFlSJoE9fWQXTkzmlfn/9qxHlYsfyBOQhBg1gxhrGKbr/5bQyze0t8zqH4jTf4gWLJLCG39dDPxfTL403H/rXmDUkaWOKUiwB22wraJCSpUptbWenNGE2KdvxvoF91YDVncOzdjcSdJXgTXwlwNLlCECUg+Uye/EHAtTvzSsSpxdlVC5lbxmn3bgfnACGaPsikd/R0Jl6uNiaPpLP34RLnSFZapvsq1CfLs8Qun5AuUrhq2KUetb7D4rcDVmPKEMvZgyTf/CaTDnYsWtntTgC7nCyokULznvZt7dpXlAtMP2u5xx67roxQ4yLxuCfFfQvP4b7znGmpruGbLIrXPpoAKSwQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CC6PR12MB857392.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261021121427099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261022075727099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S0lyYTc1Mlk1SkhoNTB4LzZKQUxsV0RDTjJra1lCTHUzK3ZWeGtFYXdQTFZw?=
 =?utf-8?B?Mi8zQS93L09DTERuOFBBVkE1eE9tL29PTEp0OGVYKzN5Uk10SG90TGNGRTBr?=
 =?utf-8?B?UFZlN2lVaXhTY0d3T1Y3VEtVNktDbFRONkZ5ZFU4WGIrck5WU0R5aStqRnUw?=
 =?utf-8?B?SWtjTWh5Zk50T24zRUg0bC9ZYkRTejN6aGVXdEU0dG5CNmJFZFRZU1JnakRy?=
 =?utf-8?B?RzlTMVpEU1pON2JYdWxLZzZtODhWQ2JPTHBoUkVQTEUvL1l3UWxXdVJ3ZWlY?=
 =?utf-8?B?Q1RDckdhcmt1Y0pjcDJiUXFMZkhGNVYzSEhKZURINFdTRDFQTVRaWGpBdUNr?=
 =?utf-8?B?Ny9UNHB4MlVjaXJCbVVqMFBiSG9ycW1XbXZnVEhkOHpzZnZjRWVZb01sVFMv?=
 =?utf-8?B?RFl3U2NQSE93cmw5NDVUdVJHRWQvUXhmMThzY0pWWDFzNzNvaVA5ZHR0VEpI?=
 =?utf-8?B?YWUzaVR4NS9RQ05mYmNCSFdQODJVemkwL1ltaldIVTY2azdWaGZnN1c3Sm1P?=
 =?utf-8?B?clEwMHVkZzVxYVgwKzF3RGpCWHc5RktNODMrRFdUQkNVSm0yTWhoU25GUGdJ?=
 =?utf-8?B?dUNpUk1Bd0QyU2FZZjVwRDNFaVg4c0xIVHZMRXVzc3BMTU9EeVNuSUJXRHJw?=
 =?utf-8?B?OW12V3FVdzVlUVhwMG5iL0ZIUnRGZUtyWFlEM1pJNWJCSHN2K0xxZFVNa1JU?=
 =?utf-8?B?UzVia0s1Zk9HeDQweHdlb2JzdnY0S2hiNncycENJWDJLQnhrRkR2eXRLb09p?=
 =?utf-8?B?NmdvSFZiVWtVYUNiTUF1MG9vcHhaWXZHQTFwVjlVaitVWHNZb0tkcU5GWFNN?=
 =?utf-8?B?RlBTWDJNVFR0MEdIdnJYWTVEY2s4T1QyeXc5RTZYT1RFSHBhOWRLVE9JN2ZV?=
 =?utf-8?B?QXkrd29CdnBzMmdtMEVPQ3F2SW5LVkZKbmhnSkdMNGF2TGZwL2Zkc0NKanJi?=
 =?utf-8?B?b0hwZTBwRDhXSEFDMFRuQkR2ZHJiR3hNU2JpVTRpSG5zZ29HSlRlWXVRSHFC?=
 =?utf-8?B?WVJzU0syZ20ydHBsY3MzTDRTenYxa0JFSHU4Z29LTUt1bjJHa3c1cFBhU25X?=
 =?utf-8?B?enRaeklwYjMwc0ZGNXJBRnpTMTZNNklGaDJId2xKcHZMQW1vbllVVjc4cUVo?=
 =?utf-8?B?TjVoeXhJaUdzWTROR0NSdkJXWXptY1dFZjE1NnRXaGswOUp0YXIyNnZML282?=
 =?utf-8?B?TkZJYmprUHphUGtVZWhJaFZjS1ZubWVJVkNCdnpTdzIwYXUydTBzY0lWczg3?=
 =?utf-8?B?cmRLYlU0dG8xK1pMQXcwWm4vWnAyQk1sVE1DSTNtT3M1MnhnTGpqYktOVzdJ?=
 =?utf-8?B?Zk1UTGNyLzNmbmFva3BkZ28xZDl2c01vQUJNMEhZUmRMSFNpWS9UbER1dWlF?=
 =?utf-8?B?cUJWbXh1c2ZsaDI3eE16dVJYRy8zNVlnUzc0UGJ1RHRaaElnemljUE03VkVp?=
 =?utf-8?B?Z055bHU1NWV6eXM1MWxYdUZwQzVvMVhEU1RtdTkydzdkcG9iQ3JUQlN6M3Br?=
 =?utf-8?B?RElxMEdlZ0RiYUEwa1VTWjkvZ0Z3VnlUYnhsSFM0cnIwRlE1VjRtZ3h6MStI?=
 =?utf-8?B?STF0OWpVMUl5T0dJL01XTEpYbFkzeW5XK2o2QXVUdW1UNmRJRVBMT2V2cXJ0?=
 =?utf-8?B?c0tleTFRdG1TOFVLYjkvNDhGQU9abkR4QjdMSXEvR2c4VTJEalNJZkczVUtS?=
 =?utf-8?B?VUM5b09lWFJIMGV0Z3FXakw1Z0pKN2t0cW00Slg1b01xQVZLMzVIZnI3SmpL?=
 =?utf-8?B?QjF1VnZVQmtCWG51ZElPZnVvemVZSEZadDM2VDM0MXdmaUdFbUNTMWVUb04z?=
 =?utf-8?B?aFlGam1xeVhyRXdVbkthOGhsREN1K1ZiY2hDQndiblNDMGZIaUlGSmZLNWxG?=
 =?utf-8?B?dlp3dHN6LzJqN1hkY3BSY1NzRXVCNllNNlY2UGZ2cVU1TW41aDNhaUZSUlNO?=
 =?utf-8?B?M2U1MGNCM0RiMDhQVzl4MjI3R1hDZHNpT0ExS3VjZVRRS25UMnRRVkJjbFJa?=
 =?utf-8?B?NUJFOFU2dE1WaFc1eTVUbmRoQXdpTERyVlJXOEtsWHZrZzBLaWs5eHBaeFBL?=
 =?utf-8?B?UW5TQlFuMHFUSVNVeFpCRFlRb3hKYUxpTHpYZXhrMHVpdDBSNDdRWjlwS0Y0?=
 =?utf-8?B?b1ROVFRuSUsrQXlPc1lSaTJIckJnVlE3OTJTMldnbDVYdnZDWnJaRDRRd0dZ?=
 =?utf-8?B?SHUwYmEvdTFwaGVCUk82QUlZV0dpM0RyR25PZCtsVE9lbHBTc1VKWlVOQ05T?=
 =?utf-8?B?cmdKK25halduM2RYRFp6Z2IwSDdnTVpXa2hUYVFMZndCbVNpbitnclk2RUEv?=
 =?utf-8?B?QU9iM3FOenJDZVdQNjF1U29nZlc1UE9LK0NxWDlaQkFVUEFDb3hQQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c9692693-7b53-467f-6399-08df52395e4a
X-MS-Exchange-CrossTenant-AuthSource: CC6PR12MB857392.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 19:04:05.9510 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: egGMxNieZ9mzIvWdhXKdtgvSsqhc5N5AnulPK7r8D6+AkqLDFsTlUkb+OwPdKcz4EGoPG7sBGDwDPm3Rg0z0OA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB706199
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



On 11/23/26 07:22, TAKANO Mitsuhiro wrote:
> [Some people who received this message don't often get email from takano32@gmail.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> 
> The members of the union in dc_probe_status are described one by one as
> @u.bandwidth_mbps and so on, but the union itself has no description, so
> kernel-doc reports:
> 
>    dc.h:2225 struct member 'u' not described in
>    'dc_probe_status'
> 
> Describe it, saying that the member holding the result depends on the
> probe type.
> 
> Fixes: 52771a3254ea ("drm/amd/display: Wire probe commit path into dc_update_state")
> Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>

Reviewed-by: George Zhang <george.zhang@amd.com>

> ---
> v2: the AI disclosure moved out of the commit message, as Weijie Yuan
> suggested; no change to the diff.
> 
> Written with Hermes Agent, an LLM assistant; I reviewed it and ran kernel-doc
> on the file before and after the change.
> 
>   drivers/gpu/drm/amd/display/dc/dc.h | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/gpu/drm/amd/display/dc/dc.h b/drivers/gpu/drm/amd/display/dc/dc.h
> index d3c484f45333..debdd69bbe4e 100644
> --- a/drivers/gpu/drm/amd/display/dc/dc.h
> +++ b/drivers/gpu/drm/amd/display/dc/dc.h
> @@ -2207,6 +2207,7 @@ struct dc_probe_latencies {
>    * @valid: true if a measurement was latched.
>    * @measuring: true if the hardware counter is currently running.
>    * @type: type of the probe that produced this result.
> + * @u: probe result; the member holding it depends on @type.
>    * @u.bandwidth_mbps:         peak BW in Mbps (DC_PROBE_PEAK_MEM_BW).
>    * @u.latency:                min/max/avg memory latency in ns (DC_PROBE_MEM_LATENCY),
>    *                            stored as struct dc_probe_latencies.
> --
> 2.53.0

