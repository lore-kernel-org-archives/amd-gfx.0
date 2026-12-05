Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E26606A32C
	for <amd-gfx@archiver.kernel.org>; Sat,  5 Dec 2026 00:18:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vMqvCejf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C0C0F1131F4;
	Sat,  5 Dec 2026 00:18:19 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010018.outbound.protection.outlook.com [52.101.46.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 512A11131F4;
 Sat,  5 Dec 2026 00:18:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bEToxHmH6644sgqw30ZOzYjMQTxmRRmYyBD00yKTVm5QzlgyH0Zy38oU3iiXcGplUU/Q3E63x42AdPQ4fQnESl3smYMHlgCBCSs5aZ2xUh/cVFPKeh9XMqJGG6Y2Z3fYY/iNBZJ1nBI6mQC6prPb/SbFhckBNLCWIF5vlaSl3qzZVH36myysaBQuomfOgVQep5D/2fB5l8El0f6vu0JPni0AFrsnFBoDoxioj0juxufD4oS3mI5uUu+3W5K4VX9lFc5H9xsk738/QD3ezSVJz2GmdFMoq5OJrWSIvIoTlsn2xrdljkhqfdg1d3GOiwLf8tZ/0jRHvdzXGDKRBbScgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YagPiKp/fvJF50vS78AzGRprED9OXNlp7I6eaqfnl08=;
 b=SaevsOeAY8O4YUBPm6JJXbiN1NRrjmtV5iiOWABBDacPSPr3/65bvEXhIVQU/NBXP2clHtY4ZDAk8E2cUeL1WOiSS/9PIS1aP0EN0R3kv1KC59eSA3ziFUO8gBc/uzZSC6C2ijGeAYxtRdDmpv7uK+Ht05F1n9s0tTcQlzRrof27CB3aDbieKttZBE9vbeICy68EPfQ1UTL3g4UIkY9fqiPKPehJlukEGUbnRQxC4tJ8GnIPT9pljUGj7AFzAGiukdiAE9ZBWA6o9JWnEUuM/exPhXnZ1e9eINRywGAe3jlcsYZcgwMMyXAKmgRV2l8olzJRCFu8AKiGvcGVfM55qA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YagPiKp/fvJF50vS78AzGRprED9OXNlp7I6eaqfnl08=;
 b=vMqvCejf2V23jTj+v8bU9IvGENZHxJykS9PHQS2BU6UgizuCeg5JHD1lcDu/Lqac1TfHwDl8geefbFwzfYBvtqKkmCL1isCgk2ZJHSBD9BF0h1gRHgE61NEiw0qg31/EsEvCh0k4b8bVUdYLZ6LlAKo37DkBsHtr9ay7ajuBORI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PHXPR12MB999256.namprd12.prod.outlook.com
 (2603:10b6:510:3ca::15) by SJ1PR12MB6244.namprd12.prod.outlook.com
 (2603:10b6:a03:455::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Sat, 5 Dec
 2026 00:18:08 +0000
Received: from PHXPR12MB999256.namprd12.prod.outlook.com
 ([fe80::9cc3:e12c:d992:4ce4]) by PHXPR12MB999256.namprd12.prod.outlook.com
 ([fe80::9cc3:e12c:d992:4ce4%5]) with mapi id 15.21.0688.009; Sat, 5 Dec 2026
 00:18:08 +0000
Message-ID: <cfa01e47-cfb9-4198-8379-40f8f539a643@amd.com>
Date: Fri, 4 Dec 2026 19:18:05 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] drm/amdgpu: use the per-remote UALink generation
 count in Source-Alias mode
To: bobmcd@tuta.io, Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Felix Kuehling <felix.kuehling@amd.com>,
 Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
References: <20261203-fix-u5-amdgpu-ualink-alias-gencount-v2-0-28b6d8de7c91@tuta.io>
 <20261203-fix-u5-amdgpu-ualink-alias-gencount-v2-2-28b6d8de7c91@tuta.io>
Content-Language: en-CA
From: Mukul Joshi <mukul.joshi@amd.com>
In-Reply-To: <20261203-fix-u5-amdgpu-ualink-alias-gencount-v2-2-28b6d8de7c91@tuta.io>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT4PR01CA0031.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:fe::15) To PHXPR12MB999256.namprd12.prod.outlook.com
 (2603:10b6:510:3ca::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PHXPR12MB999256:EE_|SJ1PR12MB6244:EE_
X-MS-Office365-Filtering-Correlation-Id: 4be77e95-2948-4048-489f-08df52653d74
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|261022075727099003|22082099003|56012099006|261102123227099003|261026140227099003|10067099003|261022105027099003|261021123027099003|261102130727099003|261021121427099003|261028144727099003|261026121527099003|261009223027099003|18002099003|5023799004|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: jBbXwfgNZyBPJhzN+s/JDgAOHeDVneqKp0hGietYEwRFstKhH6BankWXl479qKq/+bA/xH5lANZsWeFFumCAKlu99gkYpm285roGAjRDM5bdVq9jeEVpYnHfStXExLsdYhsRV6IVYlymjmkBcPB7x67UE4kljODFFpISIEqCd/E62ob72/sO0q+jqSSNrU7kUMZu2Q8fzKQl4uX0PhMMyXaCcVLiv5XQkkN46lgVecseKL9GSGius7kkOJ5uSqoQF/FX9db2TbvyRrY+TnAxEB/qm2Cj8hkoFmFNfoK9PlDNzyNbk8JHu9EGqfsMnqUrmoA1iHjJ0WIynz0tBtnpz/J52AQAF9BwSeOBIrM3rh5a69sB+PHwa3fBg5o12v56G9Z1scRBC3iR3Pupf0ldf2eEnnUDjyo1a7/lGhXWky78b6+sW56J3ddKyKeOxhpwHnyJtrUUaoQILJDVAbYzUWSYyimCRoEtxtU6q0vFNeveV8Xp4ZkvOX979+mGSR35H2iDHz/epeSv65X1g56XCIvM8nS1C369VzYqd8G6syrBkONiu0mXZCa6ekwWEIqKLFJYqL3n0ZiaQT//xj8dMviX5/yI/P4vkv6Kwd9Yp4C8iRP+JbG0SdAbfe5gL/dkGLR8Src6Tx4boozoN40KhampihKe07iyT6JlzcgY3Zk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PHXPR12MB999256.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(261022075727099003)(22082099003)(56012099006)(261102123227099003)(261026140227099003)(10067099003)(261022105027099003)(261021123027099003)(261102130727099003)(261021121427099003)(261028144727099003)(261026121527099003)(261009223027099003)(18002099003)(5023799004)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aEdMRmM0WWFCVWVqZzBZdk43bW93eEFkNlNqM09Ub3MrdnFhcmFpQVQ5b2hX?=
 =?utf-8?B?aVVlNDRsU0x1VGVDblJTQ0ZOZDZ0VXlObEtkdWdzOVRkT3RMbGdPOXltUXlr?=
 =?utf-8?B?NmtQL3E1NGVLdzc4ZjFlT2hVeTZFQXR0c3haRXptRVBiZWxlQTBtcEtyVldC?=
 =?utf-8?B?TDZTanM5b09rN2FwaC9GdEF2UHdLTDVDZ3UvODljcFkyNE12Mk1TWktRZUxx?=
 =?utf-8?B?MGZNVVdGaXBNa1FVRjU3d0c5ZmRXc3lrRndpWldndGJSKzd1RnBscFpMZWNZ?=
 =?utf-8?B?RUNNVGo5cksyU2tCNXZqNG16OTI1NzZQR1JiZHpIUEVZZERkbDh0WVNoZWVW?=
 =?utf-8?B?MVBWeS9ONGErOEpaQVQ2eUhUd1c1R1hOc1REZ0UwdWZMKzB2VEYxSlpWRmNm?=
 =?utf-8?B?QWh1T1FmVVI0QW9FY1R1U3dRWjBBNksyWE5NcitLZjBIWWZIREpjNWZqMThU?=
 =?utf-8?B?Y2N2M2RmVmQ0TmxmeVhlL2N0VzBGT3FIUXZyMC9wU29HMXV4SGd2a1YwbkNk?=
 =?utf-8?B?ZTBzdTcrRVErbEJJQ3dUNjN5R1pmUW5SVWlxL0lWN0NXZktlMENjSlFvRVBr?=
 =?utf-8?B?cmx0UTIvYk91ZmsxSG5GQ0J1Zmw4bkM0L21JRGZMRlVqQnZES2diczlxK3pv?=
 =?utf-8?B?dUxvRW5mdi9ZMENvZVZqVmV5RzM0NUxjTXdHZ1BRTWNyb2RsdERxRHBRSFdE?=
 =?utf-8?B?VHJ1dVhSbnk4d0RRV2UyR0NEclZGRnVMbzFRamJMZ2hwdlpkRnJUV3N1UG1B?=
 =?utf-8?B?TU8vTlRJdlRZMXVsZjRIK21MdXRuRUdGUTQ4aG5FL1BVYXg5K0hiNElWTGpU?=
 =?utf-8?B?ZjlnTWV6Ry95cnU2SXEyakc3eUNYN0Jvb1ZQZHFQaXBQUWErNXJxaGtwWWZZ?=
 =?utf-8?B?Vjh3aUdTTy9UdU1reFArdXhzTk9DU2VSNVJSQzE5bitRZytZa0ZUTW9pTW4w?=
 =?utf-8?B?bEU0VVFwU1cwZUcySGdFMjBEMU04NmxmYkN0dEdWbXpjcWtGVHlOWWJxQSti?=
 =?utf-8?B?SjVqendqTTZFYVc0ckNDR2JXSmh5TXdMNGpiUERPUkVnMmptaEV5Ymg2MjMx?=
 =?utf-8?B?SjBITldjVlJ0NDVPcWpJbDdrMENPNzUra2daeEV3SGc3Ui9LVWhYTG93cUZi?=
 =?utf-8?B?ZkNwNkordUEwSnZ3TEFSMkFxcXpNRHNpb01BUy9rdzJNZEE0eVZ5RFgrQXRr?=
 =?utf-8?B?cm1LZ0Z4bVFTb29SM2sxWWdUTjZnNWsxa0tmRmIvcmNsdmc2VWNzcU1KLzY4?=
 =?utf-8?B?RGJScnJFZWhXVGxpWllrYnI5SzU1TkFTc0tGc0JkN1lIWHpEalcvTkNxY3o5?=
 =?utf-8?B?eFlPcVVyTnFvM1JNN2ZvL3U0eEZsdC9maDFqRFpMVDd2R09xU3NUMm9tbUhq?=
 =?utf-8?B?WEFhNUJ2M0VKcWtTSG1IOTRkQkZRdkpwdGRld0o3Ym1NU3dOWVM5ZUViclJq?=
 =?utf-8?B?aUVFczFBVmVYVitQNUg1dUN5a2ttcm5WVnNmRUQ5d21nMFJ4MVV2cW5GeHdt?=
 =?utf-8?B?VXFBMFhIK1RIOHdaZ2JFRUVnTjNPV3RhS3dGV2VXeVh0ZXUzUFEyUWo1TkNU?=
 =?utf-8?B?MEt3NTRCUStpYlgxRXM0QmRGSnpHa010bytSVm5jc1B1TmkvWHVaNDJGN0w0?=
 =?utf-8?B?RTZEcEQvdXFaK1hySmdheHJBeWFmQzh1K0E1L1pGV1ZjeGYyNk41Z3JGSlZi?=
 =?utf-8?B?WHBycktlaWRJZXJDTjVnZ3JsOVE2eTB6TTlnSjRnMlZtNUdrbURjN3BqQVhq?=
 =?utf-8?B?dWM1eWJCSEsvbGZ2amtrelFXMVh6NklDYTE3dWwvanN6ODhyeHhOcGhQdHV3?=
 =?utf-8?B?akpFNzBkNjE5OHZmM3lVajJZNHpBdlRISzJaWkZiYUl4Y3VrZnYrQ1BLcVRF?=
 =?utf-8?B?TkM2R0Y0OCsyMExraEFjS0hTOXY5Um5pWVppRDc0eWRRMzZacldaSzFFNzFB?=
 =?utf-8?B?cm9qSnBVYm5hWTR0VVpCeG9yRHdENTlJTnZHOTNaK3FjRkx2RFRoUS80RjV1?=
 =?utf-8?B?M1lRSDV0c01MdVptckpIbTRQNTRtdUFaRFM3WVVrT2hxZlU3TUxLYkQ4eUVM?=
 =?utf-8?B?a0RvTWZuc2tVblovdVZNYlhUUGdWTmRyRjdScUNBUHZJNGJPbzhDYkREaU5x?=
 =?utf-8?B?enpnYWpXbEJMK0hSYkZ2SU81aW11eFY1UVdkZWZWbXVpdEgwYkdvWXFoMWEz?=
 =?utf-8?B?M0RiM3NPVHpWSElWb1l1YXprclB3dDdUdDYybVh1UzlOcHJQU2NiV1lFT0M3?=
 =?utf-8?B?dnhwRzZCSThUWGZiT2UwcEVaV0ZGUFlFOEhKWm1FMGlLa04zK1dDeEZEbG9v?=
 =?utf-8?B?YjZyenBzbWVLc0sweTE2TDI5ems5ODE1SGVvYzFBbWlwK292TVhSdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4be77e95-2948-4048-489f-08df52653d74
X-MS-Exchange-CrossTenant-AuthSource: PHXPR12MB999256.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 00:18:08.6839 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0kgjwaWVRuwfhDIf7KJaivpXfADHXbfuDjQHb0J74eazHCi/8qS4+NMX5lrzj6B6UGZzCT7LOBUruFgKoVpbTA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6244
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/2/2026 3:23 PM, bob via B4 Relay wrote:
> [Some people who received this message don't often get email from devnull+bobmcd.tuta.io@kernel.org. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> From: bob <bobmcd@tuta.io>
>
> The exporter keeps one importer_entry per remote accelerator, and stores
> the connection generation count the remote imported the handle under in
> that remote's own entry (importer_entries[remote_acc_id], see
> amdgpu_ualink_process_npa_req_msg()). The revoke and timeout loops of
> the cleanup worker read it from there.
>
> In Source-Alias mode all remotes share one NPA address, which lives in
> importer_entries[0], and four loops select imp_entry = &importer_entries[0]
> to read npa_addr. They also pass imp_entry->generation_count to
> amdgpu_ualink_check_conn_ready() and to
> amdgpu_ualink_handle_connection_reset(): in
> amdgpu_ualink_force_retry_rpcs(), twice in
> amdgpu_ualink_send_tlb_shootdown() and in
> amdgpu_ualink_unmap_all_npa_addr(). That is the generation of accelerator
> 0, whatever the remote is. Since a generation count of 0 means "any
> generation" and a non-zero one is matched exactly, the result is wrong in
> both directions:
>
>  - if accelerator 0 did not import the handle, entry 0 holds 0 and every
>    remote is accepted, including one whose connection has been
>    re-established since it imported the handle;
>  - if accelerator 0 imported the handle under generation G0 and another
>    importer R imported it under a different generation, R fails the
>    check: its bit is cleared without sending a TLB shootdown, and the
>    connection reset for R is skipped or done against the wrong
>    generation.
>
> Exact matching makes the check stricter in the first case. That no
> longer affects the unmap: since the previous patch the NPA range is
> unmapped whether or not the importer passes the check.
>
> Use the generation count of the remote's own entry in the four places, and
> keep imp_entry for the shared NPA address. In Source-Ident mode imp_entry
> already is the remote's entry, so nothing changes there.
>
> This issue was found by manual code review with the help of an AI coding
> assistant (Claude Opus 5.5), which also drafted this patch. It has been
> compile-tested with W=1 and smatch on x86_64 allmodconfig (no new
> warnings; the only warnings are four pre-existing ones in this file). It
> has not been runtime-tested: it needs UALink hardware and several nodes,
> and no reproducer was built.
>
> Fixes: 8ad8d0cdb4c3 ("drm/amdgpu: Cleanup exported UALink handles")
> Fixes: 003da01f2022 ("drm/amdgpu: Send TLB shootdown on exported memory unmap")
> Fixes: e6b969fe8d28 ("drm/amdgpu: Reset UALink connection on failed TLB-shootdown send")
> Signed-off-by: bob <bobmcd@tuta.io>
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 26 +++++++++++++++++++-------
>  1 file changed, 19 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> index f23dfed0c92e..9b5f3949ec81 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> @@ -2614,7 +2614,7 @@ static void amdgpu_ualink_force_retry_rpcs(struct amdgpu_device *adev,
>         struct dma_fence *fence = NULL;
>         struct amdgpu_bo *bo;
>         struct drm_exec exec;
> -       u32 remote_acc_id;
> +       u32 remote_acc_id, gen_count;
>         int r;
>
>         bo = exp_xa_node->bo;
> @@ -2633,6 +2633,10 @@ static void amdgpu_ualink_force_retry_rpcs(struct amdgpu_device *adev,
>                 else
>                         imp_entry = &exp_xa_node->importer_entries[remote_acc_id];
>                 npa_addr = imp_entry->npa_addr;
> +               /* The generation count is per remote, also in Source-Alias
> +                * mode where imp_entry is the shared importer_entries[0].
> +                */
> +               gen_count = exp_xa_node->importer_entries[remote_acc_id].generation_count;

Good catch again.

One minor comment, please make a small helper for this gen_count since
its used at 3 places now.

Something like: amdgpu_ualink_imp_gen_count().

Other than that, it looks good.

Also, please generate a less verbose patch description if AI was used to
generate it.


Regards,

Mukul


>
>                 /* If the connection state changed while we are freeing
>                  * the BO, then ignore this importer. We will unmap this
> @@ -2641,7 +2645,7 @@ static void amdgpu_ualink_force_retry_rpcs(struct amdgpu_device *adev,
>                  * the importer_bitmap in the same function.
>                  */
>                 if (!amdgpu_ualink_check_conn_ready(adev, remote_acc_id,
> -                                       imp_entry->generation_count))
> +                                       gen_count))
>                         continue;
>
>                 /* Set PTE.X = 1 */
> @@ -2695,7 +2699,7 @@ static void amdgpu_ualink_send_tlb_shootdown(struct amdgpu_device *adev,
>         u32 accel_id = adev->ualink.info->ppod.accel_id;
>         struct amdgpu_ualink_importer_entry *imp_entry;
>         u64 npa_addr, size;
> -       u32 remote_acc_id;
> +       u32 remote_acc_id, gen_count;
>         int r;
>
>         size = amdgpu_bo_ngpu_pages(exp_xa_node->bo);
> @@ -2712,9 +2716,13 @@ static void amdgpu_ualink_send_tlb_shootdown(struct amdgpu_device *adev,
>
>                 npa_addr = STRIP_NPA(imp_entry->npa_addr);
>                 npa_addr = GENERATE_NPA(npa_addr, accel_id);
> +               /* The generation count is per remote, also in Source-Alias
> +                * mode where imp_entry is the shared importer_entries[0].
> +                */
> +               gen_count = exp_xa_node->importer_entries[remote_acc_id].generation_count;
>
>                 if (!amdgpu_ualink_check_conn_ready(adev, remote_acc_id,
> -                                       imp_entry->generation_count)) {
> +                                       gen_count)) {
>                         clear_bit(remote_acc_id,
>                                   exp_xa_node->importers_bitmap);
>                         continue;
> @@ -2737,7 +2745,7 @@ static void amdgpu_ualink_send_tlb_shootdown(struct amdgpu_device *adev,
>                          */
>                         amdgpu_ualink_handle_connection_reset(adev, remote_acc_id,
>                                                 AMDGPU_UALINK_CONN_NOT_READY,
> -                                               imp_entry->generation_count);
> +                                               gen_count);
>                 }
>         }
>  }
> @@ -2757,7 +2765,7 @@ static void amdgpu_ualink_unmap_all_npa_addr(struct amdgpu_device *adev,
>         struct drm_exec exec;
>         u64 npa_addr, size;
>         bool unmapped = false;
> -       u32 remote_acc_id;
> +       u32 remote_acc_id, gen_count;
>         int r;
>
>         size = amdgpu_bo_ngpu_pages(exp_xa_node->bo);
> @@ -2776,9 +2784,13 @@ static void amdgpu_ualink_unmap_all_npa_addr(struct amdgpu_device *adev,
>                 else
>                         imp_entry = &exp_xa_node->importer_entries[remote_acc_id];
>                 npa_addr = imp_entry->npa_addr;
> +               /* The generation count is per remote, also in Source-Alias
> +                * mode where imp_entry is the shared importer_entries[0].
> +                */
> +               gen_count = exp_xa_node->importer_entries[remote_acc_id].generation_count;
>
>                 if (!amdgpu_ualink_check_conn_ready(adev, remote_acc_id,
> -                                       imp_entry->generation_count))
> +                                       gen_count))
>                         clear_bit(remote_acc_id,
>                                   exp_xa_node->importers_bitmap);
>
>
> --
> 2.56.1
