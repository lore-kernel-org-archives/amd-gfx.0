Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB8CB606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 09:06:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JImexcf/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 67D2010E664;
	Wed,  9 Dec 2026 09:06:50 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013018.outbound.protection.outlook.com
 [40.93.201.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA8CF10E664
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 09:06:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RkL9tMjZf7JThSZNIc0NV0zAu8lSlk2kmEMEiLTyKJb81T44z0+2S9v4XA7G1YsA8P48dMEtJYlHn+UQcZppf/KazkenK9aW9tGyNXNSxIAeLejjrQ76gzaB4O5tjOTbra3trsOtvoirg+bdd5yrGfBIG3hsCwVqZ1DAW1bfdxkNU2isAnY7g4+KCJ63T9M8/iwkVm81rdhTlcL/8DEPGQp79OKkNldk26+fZ89LFze3wh+KuEhXZPYFmVuqBkDmqUXmOX9ugXI9ciEvhz1fPoMSnC7AE4nP2tzN2atBfq/72nPJ7R3rhTgaBYArorG4vqvabdhJq6xAAeqZxbsYeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3SLxIAvLFIORIBhC2zkbsxfRZXGhCxwdTF4UkqLjekg=;
 b=hSjqC9mfFPX7Cq761aYtz+yu7nCNt9vVdQa6DwCCCcx83o1hQvoaFxdKsj0J2fqrNXat8kj6cXw5OUkD1aod6IGGfM4PC3S7EFXGAPsFsO/EOcwPrMDXdvLktrFPcC+u5ALehGPppZQnze+/hHaFlwR4fgGiSiFVJIfdUNz7b6UCW1nulzG7s8CtwhaWttAvOxSpXRS3tmzax3e88c641WzwPsbgkLkzHK9V1TEWilJ0BfukvK0hs4BqzV70E+CLv0GpU8Z8J4jlfE7/HL+Iuin9Cdm82Vef5oIFDH9UkXynSjaEfOA21w0E9NXPIGmT7e4/7L8tM6JVAWeex6orhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3SLxIAvLFIORIBhC2zkbsxfRZXGhCxwdTF4UkqLjekg=;
 b=JImexcf/iHTDt//EgozXylkizr5h/ZEsO1Enyr24Odv+VjiwXUEPwgR36B9vsyRnLS4BWegAkIHP3fYut8uAdhEkG2CtKrzUavKg6tft073GSwW4FHGTkUwEy6xZUlGq58Afc/XGq8eoZouDanoYUapXR126ceNtBFo0x5+joUc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by SN7PR12MB8435.namprd12.prod.outlook.com (2603:10b6:806:2e2::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 09:06:41 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 09:06:41 +0000
Message-ID: <20ffcbe7-0629-4abd-85c1-d08011935113@amd.com>
Date: Wed, 9 Dec 2026 10:06:36 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 1/7] drm/amdgpu: Check correct field in
 amdgpu_ttm_tt_is_userptr()
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 amd-gfx@lists.freedesktop.org, "Jesse.Zhang" <Jesse.Zhang@amd.com>
Cc: kernel-dev@igalia.com, David Francis <David.Francis@amd.com>,
 Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>
References: <20261208150920.40443-1-tvrtko.ursulin@igalia.com>
 <20261208150920.40443-2-tvrtko.ursulin@igalia.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261208150920.40443-2-tvrtko.ursulin@igalia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0100.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cb::14) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|SN7PR12MB8435:EE_
X-MS-Office365-Filtering-Correlation-Id: 6391437e-42dd-4df4-0e29-08df55d3bcf2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|4143699003|11063799006|261021121427099003|261021123027099003|261009223027099003|22082099003|18002099003|261102123227099003|56012099006|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: YUcKkI1P5ZuKoErRzB8AfGDe3gkFYcvB2Og8VS2Zj3+z05im64kkd2a2qYzLzgGJB/t2EgZlPoKAH5+JrL77EA5xRJg3xbzXqEWoQvrIUmQro4qL819PATwXDQ1KbMVTcTR0ODT0idFlL92681t4bIl+rWjqZ9aMFuVKrsjAy5MH8Iymrp6Bn7a+SWfQsYg5nA7pyS4kptFwatP9mnVmYurLYChCl+ddxNw+cToGuYmRD4jtWpATk4jfS295x/UHo2GBEXbwtZ9uV2ACXd8Cu4mAFTLbLB0L6LX4qQOnGIgwKxB9PkqJMIfoLBtcpxofSu/RWRkDys/hy7Y4p+xvUMXcsRdJf+zCJli7LPDbBa0qMoTQ7gLPVdOXl0moff4Pf4VnKfe/fKPPhjor/AtqdkG15U12PT9VJ20myogH92WXJXnfL5wX8XGGVwWwiJKlrPCrHp9kHXXaMZS8b/aJOTVs/i/NbgRqY/zciIdU7oybLD8jGVQuwiMXmfFvjY3GTovSBN7lvGb1diFt8g3eZEpO8FMYvjhNTLbfzr0YccF0AjJYVh6u9VEXEYdLkUTDxRAEYRDSBBBIdU8N7Dt3x45AOFD2rYvcriptsyhPuHTXx6s1ur6nbSkEBfLdk+c05EiI89d//Fx3hcx9XE3bRhlnzjZOdL/4Bsbiq9L00Gc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(4143699003)(11063799006)(261021121427099003)(261021123027099003)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MWVmYkw3SzFFRXptOEtBY3BYM0xCRFhxb3N5NVlCV2tPTnhYQUlxYjQ3UmVy?=
 =?utf-8?B?d0t2K2h4eHQyUkVWRzUzYkVFR3BwamlKQzVYYnJGV0x2OWp6dFdqQkxReS9K?=
 =?utf-8?B?Wm11RkxKS3U3dXZhM1B3YVE2RU80ckErZVNaWkhhNnZTa0NSaVFqWGlNUWdT?=
 =?utf-8?B?YXJ5L0RoMVNyd1drb2ZPOFB2SG92VFZTdktDRWxTVlN2L09oWTEwRnNNcWV2?=
 =?utf-8?B?aWJqM21UUmVQUGxJU1pINDR3akMyUVkyY3N4VTh4VVR5SUhRa2UrMnpMblE5?=
 =?utf-8?B?bGZOV1kwM28wUXFqQmR3NTVYUXF6VzZXeXZFWVVHaFRXKzkxc2ROWWdHU1Vi?=
 =?utf-8?B?WnEzZk1xM3lJSHVQRjE3eFJOdzB2OE1ic1RnckQrSzNEZzJ2MFIyajByRFli?=
 =?utf-8?B?ZzQrYi91aHZCR1IxaDBTYVI2aGdHK2Q5ajRxRTFsdkFwbnVCR2hlcVRmTmZ1?=
 =?utf-8?B?TTJnQzNSc0dreUZzQTA5cG9LQUVlYTVmMjhDd1hheTdIN2hvR0NabFBSWmNK?=
 =?utf-8?B?ZTRLQUxKUS9IcmhzOHhnUmRNWHZZWkFzcXpSNVRjVnpITVRtd2M3S3JtZThR?=
 =?utf-8?B?RTJ4UjZwcWtMVStCK0pabDhJaG8zU29aN21zM21sOEMxNXFRcy8vbEs3SUVq?=
 =?utf-8?B?SkxGc2NTVzRqdkx6b2V4SFdlbGR4NGpjdk9vK3EyNlJPUTdhY3J6M2p1OVJ3?=
 =?utf-8?B?bmxHVlE3Vkl3bTRGNHBESTdnc3hkZCt6ZWJpeitEd0l2UzZCZTZQSzdMYUs5?=
 =?utf-8?B?NXRNSDd3YjJ4TjMycHh1RkVjTW9ld0R4aGxWek9Ybi9QWFVhMElmREdiekdQ?=
 =?utf-8?B?cnhaK1VKcnlWNEJ6QkRDeDkwQWZRdzZ2dWI1R05zUGNtTUpKNTREVzNpaERv?=
 =?utf-8?B?UGN1LzgvR0psRmJtb1FoUkFqWTBCYVJSUy9PT2I5QVpKRHg5Yk9zUjJWR0J6?=
 =?utf-8?B?bU9yM0oyRTdNVmVnQUZZcTFuSXROazVWYTRjL3lORDhoanduV1NyOWlkS1Bi?=
 =?utf-8?B?MlowaExYVTFYZFQrdmkzUFV5a2FXL01lNFQ5bGwxYUxSNG5yWFhWRG53OHUr?=
 =?utf-8?B?THZPL0NJbDBFQmNDY1NEOHl2MlJSUUJLdjQ3a1FtMy9FaHRWbUZoR0I3UHVP?=
 =?utf-8?B?UHR6RWNNSHJqK2c3NFQxRjdBUnhuQTI1dEVHR3l3MUxlc25jSG10NTgyc1hp?=
 =?utf-8?B?NVNyTmtVaGFFVG8wZTF1dUp6NW4xemJTV0pncUFQUmpFZ0NrTHpnTmlSelVU?=
 =?utf-8?B?U3NmMnpJekYxSnEvYzVKb3huTWlkakhaWFJpaGkwZlEzRVRXWVg4V2xyZkV1?=
 =?utf-8?B?WjNEZEErZ2szZlg3bjdFTjM3N0hzVU10bnhTdGpCWTVDTjlMTnQ3am04ZzhX?=
 =?utf-8?B?eUU1SFhxVDFIK1QrckdtSGRGN1poR0NFWVZmVTFkMHVOWU11b3dsTTZyQmJQ?=
 =?utf-8?B?N3c2NWNXVzlLUSttTWpLSXFtdHhCRzVGUUxHcjNpVU50NDRrV3JSeEExNlF3?=
 =?utf-8?B?Y1lnNFFESFExTzhOeEloL2xZMW1hdTA0ZWlpNTJxR2V6QVNWcE9VZHFyV1Vy?=
 =?utf-8?B?YmM5ZzhPM2VmRlhnUG9obkRXZ1FmNHFCTllnQUN4U29ibUxVZ1ZOUTdzMTJj?=
 =?utf-8?B?a0xJT2JJUE9KeWpGcTd6cGJkYjRCcHlaU0xNM1RHbytHQW9GK3E0ZlJWbmZl?=
 =?utf-8?B?aDM1VUVwQjVFcGFQRmR2Nlg1N09qVlo4OXpTcDZZcnc2T3NVRGpsUzVOZ2ts?=
 =?utf-8?B?RGk2aGl1R1JjV3BYZkovRnAzbU5SVUhMUTdXRUpYUVdPQWZWNkNZSzZ1eXRv?=
 =?utf-8?B?QmU4NGE1dWdNUlBrZFgzS2dxOTZsUHRoSTlwT0RicFM0MTlTcU9LR0lJajRp?=
 =?utf-8?B?aTVIUHVhUE95T2x0YlBhdGFxUWJYQ281NGl4cnk0MVg4b0RFR2dJYTJsRDRa?=
 =?utf-8?B?STEzdWlVRVNkcDVQRkF3K051bHA0NkU0aVlENnBnZ1FubUczWUREOEZncFhl?=
 =?utf-8?B?Qk1OWVI5ZUFrNytUczlrNWNYeVN5ZFZrdG9FdHJVWFBmN3NYUldZK1Q2bjNw?=
 =?utf-8?B?L1JqYXlBb2lEYnRwWW9jTGJaUW9FZUlWMnluU3NIa2wrcjFGSkticmN3ZEZQ?=
 =?utf-8?B?SU50dXZMNzhncG9Ja2MyVU5oQXhldWVEeEJ5RFVXalJrTUx3L3Bzd0c0d0Nw?=
 =?utf-8?B?LzZzMlQxMEQvRmV5eHFnT1F0Q3grRlI2bitQSXNkNWU3T3BQSy9BWHY5SFlD?=
 =?utf-8?B?dEpLMnRacXhXdzRKZEVYVFBNemYvbU9KZ1I3eUNqMnRSV01IeUpRaWN5WkM3?=
 =?utf-8?Q?9HxuqW+qpbYMcGfAss?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6391437e-42dd-4df4-0e29-08df55d3bcf2
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 09:06:40.9851 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Vq0b+u8VYeQguXX2smSNin99Uqw3h2gghMkyeQslZPNJ1mXK7miUhOk78k2O47ts
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8435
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

Alex do you want to pick that up?

IIRC Jesse came up with something similar, but I think this here is the better approach.

Regards,
Christian.

On 12/8/26 16:09, Tvrtko Ursulin wrote:
> Presence of a task is a better indicator whether something is a userptr
> than the address of an userspace VMA.
> 
> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> Suggested-by: Christian König <christian.koenig@amd.com>
> Reviewed-by: Christian König <christian.koenig@amd.com>
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> index aafc120cf4f0..4061e9c4688c 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> @@ -1418,7 +1418,7 @@ bool amdgpu_ttm_tt_is_userptr(struct ttm_tt *ttm)
>  {
>  	struct amdgpu_ttm_tt *gtt = ttm_to_amdgpu_ttm_tt(ttm);
>  
> -	if (gtt == NULL || !gtt->userptr)
> +	if (gtt == NULL || !gtt->usertask)
>  		return false;
>  
>  	return true;

