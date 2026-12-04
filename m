Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B375606A687
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 19:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LKg5VBE0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6023310EC56;
	Fri,  4 Dec 2026 19:02:18 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010049.outbound.protection.outlook.com [52.101.85.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A5A310EC48;
 Fri,  4 Dec 2026 19:02:12 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X1M5U1NgMfRKvzX+mkgBeidR5261G0i4jpbQWUedEjSsvo+1VHazIKs0jafxpiBMFj3phMPGrziPus5MzdXOWiosnwsIkUmiwxnjxaWsfDvJEsmNA7Yy2eiWsCynkRCQYl8xs3dhpdldFs/nYWXqhL+o4/Kb08uuVp378rXcR1S3Taj3OdMx/+oYZW1zRpmaE+3dOT8foKxh/F1bP/quf7QjhRlw3bWvjecHFRxGSU57RcAZ+AWHVLIASvCQGAH/6JrRIpzoDvPTajqYkA/8aJxUtlnKK1rA4efotFEPeuAP95UP/S3KhiQcqmQEBI5CY/mGDFJIPB6vEJT0FpnNgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c6DA92gN13NffIsxqwoFzxl7PRMEpwB6yDd3g+m7T2o=;
 b=CO4OPaiW08myllBEMgnhxwPG/CCzJnKrYbVmXnm9DQLgvDdii3J0Uc8TzhHPKnByLrMNxm+/gLiotKrsroGCvFa2uDY9upczd49TDEfi12q+BcE+Ob14N1nOJe7U5NxfcRy/YMIfaGvTLz7AuYtc6P6vQ+tWK18O8tYMhW1I48724U1s3Jx/HRh4jst/nxPI6+fuS5otbA3emEAtvjGpaJK+u0oqwaRn03AsBk5uz8kw90+ZALTv/wtwMTaL/BicQzpZFEGGBDVBY0yhgS/bxSZDo+uQnlxaWUEDyNL92JEdUkaUucHRcgvT9IrrxXvcsD9ssL7qfS19FGM8XBzM4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c6DA92gN13NffIsxqwoFzxl7PRMEpwB6yDd3g+m7T2o=;
 b=LKg5VBE0atmw/wYBUw6jHHXitj58ouwi+6YbKC0Ur4p4VjQWZVr9N+bbgblji0ZoT2r04uks72hwdql1LsjBzDxeRygivKhWhd4WzImqIkY9GFiVSUtmGtcaOb++qIVbNFdee6Ll2E62Pm/DE3B3O9VXQ1YBwE3WXrd6PX8F30k=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CC6PR12MB857392.namprd12.prod.outlook.com
 (2603:10b6:170:204::17) by LV8PR12MB9269.namprd12.prod.outlook.com
 (2603:10b6:408:1fe::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 19:01:39 +0000
Received: from CC6PR12MB857392.namprd12.prod.outlook.com
 ([fe80::9e09:3754:6864:b256]) by CC6PR12MB857392.namprd12.prod.outlook.com
 ([fe80::9e09:3754:6864:b256%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 19:01:39 +0000
Message-ID: <697d8989-bc98-4836-86c5-22ee7e576305@amd.com>
Date: Fri, 4 Dec 2026 14:01:37 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amd/display: Document the return values of the
 dc_update_state helpers
To: TAKANO Mitsuhiro <takano32@gmail.com>, amd-gfx@lists.freedesktop.org,
 Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>
Cc: Rodrigo Siqueira <siqueira@igalia.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261121061516.1830533-1-takano32@gmail.com>
Content-Language: en-US
From: George Zhang <george.zhang@amd.com>
In-Reply-To: <20261121061516.1830533-1-takano32@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT4PR01CA0223.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:eb::15) To CC6PR12MB857392.namprd12.prod.outlook.com
 (2603:10b6:170:204::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CC6PR12MB857392:EE_|LV8PR12MB9269:EE_
X-MS-Office365-Filtering-Correlation-Id: 210ba7f4-7e8c-4207-886f-08df5239070b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|11063799006|18002099003|6133799003|261009223027099003|22082099003|56012099006|10067099003|261028144727099003|261102123227099003|261026140227099003|261021123027099003|261022105027099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: KcbcFpXOcCTxWeYzIaVB5Ju9O9ba03P1BGfZsMA9wFW3Qb74Vo/rVxMgNwOM1OabNtWUPlgI0qe57Pv3pCKU4e0DEQjJj5Wo2bwzUutpPC2CtD6aVhP/y8K79rrTSOlywqSpd9OdYIlv5k2DNQ69xJxfYD/KiigZK35KkDAk+pdUo2Q9Ozc8KMzkQDqHZWNAvUIDDy5/0pM6LZPrByULcyloauYx/Cq5oQPFCX7x+8m9B+GVbtjniyb0fHZCspz1U72G8pSSKLBQvjqXAh7QvQ8cJzOa6G1INX+hPXmStitcECYBKeQoo90pwC50jzP3srP2uTTx4zLjFNSviKTs/r2OZStLBNg9qx3c6caMTzq/2SQcRWEEgOsnnS+wUioDBzXgXoUCLxcTkIPyqCT/lUKtR+lhnqF8iiP6KG5vMm7Z/LhrZ15HcdiOFd30hMlJ8LUPmtBOywQLSVkcq0nMu6e+7Zy4leeUdDYtnWwtXP2xBU5NJotm950Ur2Nxnh3MCMCMdb0AV5lOOnLQfQhD2U4Y4jBBpkIi5qNctnAJ1eTss+SpXDQTnmYygTyT0X9lVJ1gyT2RHp+JK7d1ZBNvvGxwtvYmcnrvqDEHDjgG7qdL9D86d7JCXu1bbZvw/KR6biyGCRCkSp4YpERlaaARv1X1g9OhDnS8PpTl0Z4eSc8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CC6PR12MB857392.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(18002099003)(6133799003)(261009223027099003)(22082099003)(56012099006)(10067099003)(261028144727099003)(261102123227099003)(261026140227099003)(261021123027099003)(261022105027099003)(261021121427099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eU9RcWhKeHpqSXJnWEJEUGdVTnVLQ2hWeWZTWTdrbnQ1NzFyM0t3WlRhbTRV?=
 =?utf-8?B?ZnlYRkZRUjg1YUpQUkhianpnTE9ySTFKV1FzbzUrZExJTXlMd1IwRUo4QlBq?=
 =?utf-8?B?QUxzRUFlNzJvYWNZRTNEUFAvNVVISGpRUzBuaVRlaXN5SjBJRmJTTGtsQi9F?=
 =?utf-8?B?MXgweUdETFFOMG9NU005eFpMRWJaK3RETDVVdDRzRzNLL0l5SHJJczI4c2di?=
 =?utf-8?B?Y1lBQkVtbHpzNGQvWmNtZ1pZUlZ6elpDcXZCd0E2WFdBZk5ZOFE4amdFelpu?=
 =?utf-8?B?bk4wdUFoUFRSTFJVUC9JZVZlcTdKRnRrbUZNUDJJRytqSEFhbm5uU2cvdGNF?=
 =?utf-8?B?RUM2ZXhLcFBjSHUyMFlMSU9vRkwvc25oOXlUU1p2VE53U3YzcGc2S1RxMUNM?=
 =?utf-8?B?Qk95WUYxb2JRYTJmMExNQVIyKzlxSnJyZzR2QjhhYUxCRGxjUnJvRHpPVng1?=
 =?utf-8?B?MEg0NnN3OWtPSGRCMjlRa0dnOWdwNS9KM2hWb05yZHNSNGhPOGZYSUJWamth?=
 =?utf-8?B?SSthT2d3cWk0QmJBWU1UVTlTdWF5YlEvYnQycUw2QThvT1RLRHNPaUVZR1d2?=
 =?utf-8?B?NjV3OVFkKzVYQUlSS1FRSUZSbUU4N0lrbUhvcFdVU25zekc0UzFlcEhONGdq?=
 =?utf-8?B?RjBYdDlnNnpPTStucFJmOEt5ZmozYllGU0JYRzZ4QWFKK2EvRGdiM3ZoNkkr?=
 =?utf-8?B?VlFoZ2VVeG4relYzWmhlVnM4VENnRkE4UmdQeitvWTAxdnhmVi9ETXBKcU5i?=
 =?utf-8?B?Ri9xemxkYU03cjF3ckhWVHBEeUZ1NEtsSWRnUW03d0Y1cE9xRWhubUFtMzVV?=
 =?utf-8?B?OXNxelNCcEtOeHNreFhmaWJoMVovMEdGUUV2MkVJbkFJUmZoNWM3bWxzbS9a?=
 =?utf-8?B?QWVmT2tkOHUyZjl5b3VoK2Z6M21NTGR6YzJQU2NSbW9JVGdCYlpoZlRQYWJh?=
 =?utf-8?B?emU4enh3WlY3SEFIWDMyWGxoTjBrN21QOXVxMVpJMkFKeitidVRwTFBNRnNj?=
 =?utf-8?B?cmxOUHdtT0ZoUkpsamlJWFpHeU9pN2xKN1lHS09aa05BTnNFS3l5OHAzTmFa?=
 =?utf-8?B?ejR2N09XMTNXbGhzekQ5K1N4YnhhWkNXTGtqamk1c3M4Y0g3cFF3NWdXVklo?=
 =?utf-8?B?Vm9DekZvZ3VFMmtFRFArZ0NRQ3BNd0ZkZmlFL0tpemtDckdPZUVUU3RGSHl3?=
 =?utf-8?B?S29zd2lvanVaVWh6dnpiWjl4eTNUdkFEd0h3djJpL3Z5a1RvWFlqN3YvOHBG?=
 =?utf-8?B?UWU1cWxxWDBoWDgwQkY1QkFwUjgra3NlWHdvTDNSVHA2Z1dUVVRaYWpFUTJV?=
 =?utf-8?B?enlpSDdqQU9hcVF2U2FCQXNiU2t1L0lmUnhHUHlrcmlycFNVL2s3ZTcxcnJ1?=
 =?utf-8?B?c3g0b1o2ZUFVbU1PV21tYm11VzNJOE1COGYvRWxUUGoxeHFUdTl3OGJVRkdm?=
 =?utf-8?B?OUVBR1JzNzM2d2RaWk5zUzFKQUJrb0hKQmxiUzk4UHcvOENqdWMxRTZ6YnNk?=
 =?utf-8?B?dnhoVlI3SENZNlhTcDZDY0VhTWpOS3JpRFdWcnpNMzNrWFR6dndQSm94eHRR?=
 =?utf-8?B?VDl3a1BQSFBpcVJkazlRNFVsUEZYeGpRQ0hzaTFSQk1aSXIweGVJYWxKdlVC?=
 =?utf-8?B?Y3NLeFFqTXlhRjdtL05EeDIvZE5rTStmakR3a3ZiOFdkVVpOU2xmRmdmdWxu?=
 =?utf-8?B?YjJsSElHU1kzb3dxZTRMQ0lVTW1EZ0RZYjZIa2ErUHVCNGRKekhvZ1h4Uzg3?=
 =?utf-8?B?ZnpqVkUxL0Z3WWpEM2pBcE1mYlpMNUpVSnk2TU1wWmJqOTUycVZOSkZsV1BV?=
 =?utf-8?B?YkljUUthNmhMRDFLNHdHTzk4RXpmQWFPb3QxM3FweE96WSttSkFQTHhNSmt6?=
 =?utf-8?B?SExFMmFQUWJtZE43VWpoL2U4YmVpbk9zOGluL0lUdDFSeTU0K2ZSUVlRSndz?=
 =?utf-8?B?NFgyU1dueEFmYllsSnh6Zk43NE9DbTBuNnlxYktWc3NIMzVyejlCL3pRZWFJ?=
 =?utf-8?B?ZXNjcTZnMjFZZVJrYWpEeVdIRDdIYXdrcVFDV2J6bzloSlBmWVVkN2tVanpR?=
 =?utf-8?B?cFoySWovZTgzUVhLY01USFZLVTAzUSt4UDkrQTBram9pMEI5WDhFMFU4bnVL?=
 =?utf-8?B?dWRSMStTMy91Z3NBaUVTSEw4Z0JXejBPVE5EVlREYnhqMmg4MlhsdVd4OStm?=
 =?utf-8?B?a3EwYVJQbndZMEpLY2hIZ3pYdmd5cWlOcU9PRENpK2VPZVpENzVScldpMnVI?=
 =?utf-8?B?R1lkc01JMTVWK0FCSUpNQzdFR3FGVWFldUpITnhncTNRRldxUEdocmpjbnhu?=
 =?utf-8?B?Mk15Y1V0a1NXNW93b2QzSktBVWtSc25WMHdIMzFkY2hNQjh3cXNQZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 210ba7f4-7e8c-4207-886f-08df5239070b
X-MS-Exchange-CrossTenant-AuthSource: CC6PR12MB857392.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 19:01:39.5735 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PI7x9S3+G76vJOc2XwssOFLu/A3INonuNb/Fnqb884w+IYuCPrbhpQPLclvuRjVohoP2k18zSXibeETPvGb5gA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9269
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



On 11/21/26 01:15, TAKANO Mitsuhiro wrote:
> [Some people who received this message don't often get email from takano32@gmail.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> 
> kernel-doc -Wall reports:
> 
>    dc.h:2175 No description found for return value of
>    'dc_update_state_prepare'
>    dc.h:2190 No description found for return value of
>    'dc_update_state_cleanup'
> 
> Both functions return bool and their comments explain in prose what the
> caller must do next, but neither has a Return: section, so kernel-doc
> asks for one.  Move the explanation into a Return: section and say when
> the scratch slot is released.
> 
> No functional change.
> 
> Written with Hermes Agent, an LLM assistant; the author reviewed it and
> ran kernel-doc on the file with and without the change.
> 
> Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>

Reviewed-by: George Zhang <george.zhang@amd.com>

> ---
>   drivers/gpu/drm/amd/display/dc/dc.h | 11 +++++++----
>   1 file changed, 7 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/display/dc/dc.h b/drivers/gpu/drm/amd/display/dc/dc.h
> index d3c484f45333..231a8ca2b18a 100644
> --- a/drivers/gpu/drm/amd/display/dc/dc.h
> +++ b/drivers/gpu/drm/amd/display/dc/dc.h
> @@ -2170,8 +2170,8 @@ struct dc_update_scratch_space *dc_update_state_init(
>    * dc_update_state_prepare - Prepare the commit under the global lock.
>    * @scratch: commit scratch from dc_update_state_init()
>    *
> - * On failure the scratch slot is released and false is returned; the caller
> - * must not call execute or cleanup.
> + * Return: true on success, false on failure. On failure the scratch slot has
> + * already been released, so the caller must not call execute or cleanup.
>    */
>   bool dc_update_state_prepare(struct dc_update_scratch_space *scratch);
> 
> @@ -2185,8 +2185,11 @@ void dc_update_state_execute(const struct dc_update_scratch_space *scratch);
>    * dc_update_state_cleanup - Finalise the commit and release the scratch slot.
>    * @scratch: commit scratch from dc_update_state_init()
>    *
> - * Must be called with the global lock held. Returns true if the caller must
> - * loop back to prepare (SEAMLESS continuation).
> + * Must be called with the global lock held.
> + *
> + * Return: true if the caller must loop back to prepare (SEAMLESS
> + * continuation), false otherwise; the scratch slot is released before false
> + * is returned.
>    */
>   bool dc_update_state_cleanup(struct dc_update_scratch_space *scratch);
> 
> 
> base-commit: d0f871bfb831705d9f55479f5b2b40f636ea7b16
> --
> 2.53.0

