Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE0B606A686
	for <amd-gfx@archiver.kernel.org>; Sat,  5 Dec 2026 00:15:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=goRLi4Hz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 020D910ED22;
	Sat,  5 Dec 2026 00:15:23 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011039.outbound.protection.outlook.com [52.101.52.39])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F035110ED22;
 Sat,  5 Dec 2026 00:15:16 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IKeYjgtktgHGvW5LhQdrcO9fRZ8nqDy2ztpjrV7gJSWhkl1sYy584nfm0lfKue/mmqN2koAcVXlDN3liWA5qsNlEEh6vf9n5KkRLyjN6gagCPOjm7WiEqcMa6V8Qt5CcpUoE/7WGIEogcwMCyGs4SYv4ZktGM6GuJzGSbz2B+Q5lLK/++o34IBUGM05YYm51cDa3C6PNOzZW4ybKfCQV31JbFnxuCbLxXXj4Z5Df2dtUzhdKPDvodq8QLjjsprLVZerEYsGyu7HJduJIigJ6WX8bw6BwVZJvJdhaHTeZcTbZrOG86AaXea+0wARTW3pPaIVQR7+pfXm6TJ6XhM0wxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MQBhNN9DZBLMT3xz8iW28m2DlLzNv6K4TmhT3pmFMfI=;
 b=OKu9ebxnM5U/CtXOFNR3BBKPk0id1fIb8/pABNxJleFAmZj506e9BO6AVZGaBWd0tbiflts8Cxnv5g7ij3PlYbWuSyT+0MvycEZBy0kTUjfdk0sRj43HXS3OJzfH7nfJNbfwAzRtluLVSDTlo7b9B2U8hxhA9EV0TFGsnCbFrBtJs3z0TljmN85HmpKA7EkGaViSMmQAIaARepSfu0NBfUWhyXFOwAxvztvgpy4l03YC/k3Eye2x4KA79KdgykddVL2KwwfZrw/67NLtYPTJ08VangGrf0/OQYOaw+F2qNmxu2JTzGqGPIIQU0gieQEfd5qqlB9VM/edF2nt1pIrbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MQBhNN9DZBLMT3xz8iW28m2DlLzNv6K4TmhT3pmFMfI=;
 b=goRLi4HzWhdi0tHVWf4HCVTwE9LgAExA1WmhuEBvcJbAjR7StIa9EqjseiJ9RvMR7HDpYVmlvHQRjWXE1mvn7gAPXYzhvtMO5ZFKi9fJHZvKgg2YbwXiZzv86OURwUqQERf5fMDPxU1Y2Q5u9Az4QonOmvGkRZDUXq4QoZt7l9g=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PHXPR12MB999256.namprd12.prod.outlook.com
 (2603:10b6:510:3ca::15) by SJ1PR12MB6244.namprd12.prod.outlook.com
 (2603:10b6:a03:455::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Sat, 5 Dec
 2026 00:15:12 +0000
Received: from PHXPR12MB999256.namprd12.prod.outlook.com
 ([fe80::9cc3:e12c:d992:4ce4]) by PHXPR12MB999256.namprd12.prod.outlook.com
 ([fe80::9cc3:e12c:d992:4ce4%5]) with mapi id 15.21.0688.009; Sat, 5 Dec 2026
 00:15:12 +0000
Message-ID: <690f48af-35f3-4de5-b68f-3a3f2df090a9@amd.com>
Date: Fri, 4 Dec 2026 19:15:09 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] drm/amdgpu: unmap exported NPA ranges even if the
 importer is gone
To: bobmcd@tuta.io, Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Felix Kuehling <felix.kuehling@amd.com>,
 Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
References: <20261203-fix-u5-amdgpu-ualink-alias-gencount-v2-0-28b6d8de7c91@tuta.io>
 <20261203-fix-u5-amdgpu-ualink-alias-gencount-v2-1-28b6d8de7c91@tuta.io>
Content-Language: en-CA
From: Mukul Joshi <mukul.joshi@amd.com>
In-Reply-To: <20261203-fix-u5-amdgpu-ualink-alias-gencount-v2-1-28b6d8de7c91@tuta.io>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT4PR01CA0043.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:fe::25) To PHXPR12MB999256.namprd12.prod.outlook.com
 (2603:10b6:510:3ca::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PHXPR12MB999256:EE_|SJ1PR12MB6244:EE_
X-MS-Office365-Filtering-Correlation-Id: b79d8bc2-0acb-48a7-8227-08df5264d44a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|22082099003|56012099006|261102123227099003|261026140227099003|10067099003|261022105027099003|261021123027099003|261102130727099003|261021121427099003|261028144727099003|261026121527099003|261009223027099003|18002099003|5023799004|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: 5MAov4EHLlSW7VAH2a5XKoh7yuko3VHLgQs3l+uZZEFRmHKUcJomCjNp7hV8Kp1N0cY/BOHIzlVFo4qCXPz89GdXQQX/j+BUuZS4NpxaXcQzfrgyjxNGk5bKj4CjA33Cn89HcdZjxAUWBb2PQ30d+mHXVZ2SYmwet5Za8rhZk8ir8srIwQ7QaqHkVHHi3+aZ4cSKDmoSg5iL654No56SgWpRIN0mu7ZotexaFJPFaNMMo42OsEYH7kgZ2eQx8jAYVhRkrt/2v3WwZ8/wvlSOaMIfL2qA+7pCsh7ueQtmh6ErTyi+leA/CDSSvia+TPceHU/sxvT07tFROpA+uHDhch5QreL6WzeNllCgFYTQDqdvWd9tC6Zs46meDQpRbdnwinsn0UszgjDmbavpx86f44mVFJcGW92zrZpe79r1rJ65v6YX0SObX+7Bmt0D3HR7o9y3LZYCy8BA3SvRoGc7yIVXChBFupdJmPS8L97322JDZp9DkPfYSJEadOMEE+G/2nVkFdfKxeXX3g9fgP3pWTLK8gkoJn2/1o9z2Q+5JG1+gqIwjAyA7KbuOkclFv/JNn6fLOVLuSkXa49PDlaPssRdlcpxbSyVI2jceFsnrF6khhmBZMsGn/dZkhTjn0bLSoAW2/StRYfaEhFH20WokzLvQBmBX5+9grJg6hDKLzo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PHXPR12MB999256.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(56012099006)(261102123227099003)(261026140227099003)(10067099003)(261022105027099003)(261021123027099003)(261102130727099003)(261021121427099003)(261028144727099003)(261026121527099003)(261009223027099003)(18002099003)(5023799004)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UEs1S1E0YTFIbU1hSDBLZXFmcTdnSHUrZi9DWXVBRmRNdGNxakNYeU5HZHdo?=
 =?utf-8?B?c09wTGRJY1p3TTY0blR6OHN4RW12eUgyQkE2a3ZHZmVNUlRoN0YyWVJwbjE0?=
 =?utf-8?B?OWlVTFNMVjRIeTBiTGJBZVVXamRnM0RDZ2hSVUJPSkl1MzRXUjF0L2FESXdQ?=
 =?utf-8?B?WlV1ZTJtakxVakhjeFRvL0JsNGhtaENrczd6Mi9vNnU1N29Pc3A3dUFGNFVS?=
 =?utf-8?B?dFNWaVMxQmxzdW82ZTZ6clU1MVM0ZzQ4cVFOR21zdHA4K2ZORVNJMXRJbGVE?=
 =?utf-8?B?akZ5UkVacFJQdEZnL1NJRGQ4dHlMYUJ2djdwWDlteERWeHBBdU1lUDgraDNt?=
 =?utf-8?B?c1NVYXJwRVhNTUNMUXYzOWFWRFBiRTNtVkYyTlBDMExXUjZMbmtkcnA1NUh1?=
 =?utf-8?B?bEtFcUtINFlCaTV6WUZMRVBVQ0VWM1BUT0lkdzBiTmIxSHQ0akFDdFFIMFJi?=
 =?utf-8?B?eVErRzA5SmF2Y3dldG5CdTdBb3RDeEkzTENZUWFwTGovVTVpelRyNktVQlB0?=
 =?utf-8?B?dEJUOVY5dW0vaEFqOGgraUdxWUVtUkFjRnRQSnYyek1rcWZaUkNWN2NPb3lr?=
 =?utf-8?B?ZGRaL0JRWlpITTFMK0tRUGhEQVViNXdwa0s4NHJ1QkE5M29Cem1GeURZY2FY?=
 =?utf-8?B?NVBDWk5vd0Q1NE5zSzEzUCtyM3hOZ3N2RTVQWEp4am9vUEtvaTQ2YjIvYldv?=
 =?utf-8?B?Z1VxQlMyTDcrdWZ2dU5GU1lxWmh1RjZBUUtYZTRxRU4vNlJzamJCaGI5MG9O?=
 =?utf-8?B?Z1VDaE1BQ0gvajkvZzg4QWk0eS9mWkJucFF6cC9sQndraDBqWlBvN0FBaTJh?=
 =?utf-8?B?VHorRVQvVjdnbHNlR1huVDZiTWE5bWJKRU1WM21pbUpJanZKM1Q1ZUpZZFpQ?=
 =?utf-8?B?Q2ZDb1RZY1ROMmFUNzg1WEoyOFZEbDFjR2xpVTU5OGhqZkVNeWdIZUNtRHdO?=
 =?utf-8?B?cno5ZWdMT0NJaGVCQXhBYS9EWlJ6eUhUb0t1MkovZGhRYjM4YXE4Y0JuN1Rr?=
 =?utf-8?B?NUNhSUNsVE9mUmg1cUFPNDl2bHBTVHY2VnJJRUVUZTlFS0pCTFViVmR1dGYr?=
 =?utf-8?B?RFd5aW5PWmFONVEwTjF6UEoyMnVjZVNUOExsRTJoZE1ONlZ3U1VVbmw5dndT?=
 =?utf-8?B?WUIreHRURThNbFdIUXBSRlZ1eVJ0MFlhSnRFeEltWUdFSXRicGpWeUFXK243?=
 =?utf-8?B?M0xUcHBtK0tXUzZBS3hkdERURzRBby85QVhGRUl3akpwZ3pZZ3I1NGN3eGh0?=
 =?utf-8?B?MzB2dE9Bam5qRXVMcTEvNHlxZnpQMXdrZEZ1NjUrWmNVeGQwT0JGV1hHeWsv?=
 =?utf-8?B?emFDbVlQR0dRREt6VXYwc2E3RHhLdDcrajY3aDMxWHB4TlJyeG5LekVUVWRM?=
 =?utf-8?B?WHd3UXZDbldCZ0l5M0hSalA2ZkUrUnp1bU9MT3VSdEhNRlBmQVROck9IdUtE?=
 =?utf-8?B?NE5HN29sbDRtU1FnRERWWUl6V2MwekorbVlaWCt0M0ptazJZekFMS3pTQWRk?=
 =?utf-8?B?OENDSFlTUEdRTUY1UmhnTUROcGhpS3c0UG52S3cxUjhydkdnOFFsdGs5d2N0?=
 =?utf-8?B?Z25vWjRqVWNSMlVhRmE0UEhmRThIVHAyVlpJTnFHSE80NUNZSlhleXdRRDhu?=
 =?utf-8?B?alovTnQwU0Jic0FPNi9IUjlNbHZsYVN6cDM3L2Y2SkpsMkpjVEpUU0Q3enRS?=
 =?utf-8?B?UGZHVFp0bGxkZUtYSGkyc1JIdm1hMi95ejEwSFhSWFcybmZMQUpxZlZja0Rj?=
 =?utf-8?B?clc5bVB2cDJxRjd5UFdoeDhkZXpUSjdtc2c1L3VBcG12TVdzQU50blV6ZTJk?=
 =?utf-8?B?aURIVHU2YVR3NEV5TmNZWnkwalM4ZDZaQkJxT2RVL1dCdU9tSVJkbkxtR3Zp?=
 =?utf-8?B?RW5USkZneHQwVlZJTEZ2YUJSd3FOUmx5bGpKT2RqMUQ4RXNiMjJqaHM3TEVU?=
 =?utf-8?B?QXVPZ0lzZGNaY1BjTWR5NHlJdlc3UlhRNnhtblBFczEwL1BVWG9HdFZweUJF?=
 =?utf-8?B?UXh4eTZ4MzNhVVozckxQeHZlWUhJNXlwdDZpY3h1d2tSY01nVzFsamdKdGdw?=
 =?utf-8?B?ZmVzWFRJaVQzTVU1TzRiRWpPWHBsaVBTVGRTOXBwZnFoWW8yN1llUTBtV3hZ?=
 =?utf-8?B?TjFSU0lPS2c5Wi9BaVRMNEZlb0dvYUhFUFdsN3JoQm8vOXpiWWZ0T3VNZndK?=
 =?utf-8?B?czZlUDFnZnViUnlDWHpzWUd6cWVyQ01MWi9YTlBaOVEwQUVFWUQzZ0JRa2ND?=
 =?utf-8?B?MU9GRDlaKzQwRDl6TTJKTGhocWFhNHJFeHpKK2ZzenNpZWdHOFRLTk5rdHNw?=
 =?utf-8?B?TlMzbGlPazUvSUg3OERtNmNRNTRLeC9RNGp3cTYrMmZETmFFSTFNUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b79d8bc2-0acb-48a7-8227-08df5264d44a
X-MS-Exchange-CrossTenant-AuthSource: PHXPR12MB999256.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 00:15:12.2553 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dgeV1U4NFYA9ohj+0MH3785qHAi6qKfhpep38J99O91qyN78IbMh0AriZRmLZUhDjYRElQ/ddPIGoIaYWzr5CA==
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/2/2026 3:23 PM, bob via B4 Relay wrote:
> [Some people who received this message don't often get email from devnull+bobmcd.tuta.io@kernel.org. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> From: bob <bobmcd@tuta.io>
>
> amdgpu_ualink_exp_cleanup_worker() revokes an exported BO in this order:
> copy the importer bitmap, set PTE.X, send TLB shootdowns, unmap the NPA
> range(s) from the local NPA VM in amdgpu_ualink_unmap_all_npa_addr(),
> unpin and unreference the BO, and free the NPA VA range(s) of every
> importer in the copied bitmap with amdgpu_ualink_free_all_npa_va().
>
> The unmap is skipped for importers whose connection is no longer ready,
> for instance because the link dropped or the remote reconnected under a
> new generation after the revoke, or because its TLB shootdown failed:
> amdgpu_ualink_send_tlb_shootdown() clears their bits in
> exp_xa_node->importers_bitmap, which amdgpu_ualink_unmap_all_npa_addr()
> walks, and the latter also skips any importer that fails the connection
> check itself. Nothing unmaps those ranges later:
> amdgpu_ualink_revoke_exported_memory() already removed the importer
> entries from exp_handles_list, so a connection reset no longer finds
> them in amdgpu_ualink_cleanup_exp_xa_entries(). The BO is freed and its
> VRAM can be reused while the NPA VM still holds valid PTEs pointing at
> it. In Source-Alias mode this happens whenever no importer passes the
> checks, because the shared range is unmapped at most once.
>
> The NPA VM is local to this device, so unmapping it does not depend on
> the remote. Pass amdgpu_ualink_unmap_all_npa_addr() the caller's copy of
> the bitmap, the same one used to free the VA ranges, and unmap every
> range in it: once per importer in Source-Ident mode, once for the shared
> range in Source-Alias mode. Importers that are not ready still get their
> bit cleared. A connection reset that ran before the cleanup worker has already
> cleared its importer's bit, unmapped and freed that range under a
> reference that keeps the cleanup worker from running, so no range is
> unmapped after its VA was freed. The other caller,
> amdgpu_ualink_teardown_exp_xa_node(), passes the bitmap it frees the
> VA ranges with.
>
> Reported by the Sashiko AI review on v1 of the generation count fix.
> This patch was drafted with the help of an AI coding assistant (Claude
> Opus 5.5) from manual review of the code. It has been compile-tested
> with W=1 on x86_64 allmodconfig. It has not been runtime-tested: it
> needs UALink hardware and several nodes.

Good catch.

If the patch description was generated with AI, please ask it to
generate a less verbose commit message.

> Fixes: 8ad8d0cdb4c3 ("drm/amdgpu: Cleanup exported UALink handles")
> Signed-off-by: bob <bobmcd@tuta.io>
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 26 ++++++++++++++++++--------
>  1 file changed, 18 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> index d025b4183b29..f23dfed0c92e 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> @@ -2746,7 +2746,8 @@ static void amdgpu_ualink_send_tlb_shootdown(struct amdgpu_device *adev,
>   * only in Source Identification mode.
>   */
>  static void amdgpu_ualink_unmap_all_npa_addr(struct amdgpu_device *adev,
> -                               struct amdgpu_ualink_exp_xa_node *exp_xa_node)
> +                               struct amdgpu_ualink_exp_xa_node *exp_xa_node,
> +                               const unsigned long *importers_bitmap)
Since you're touching this function, please also fix the comment above
it: it is used in both addressing modes, not only Source Identification.
>  {
>         struct amdgpu_vm *vm = &adev->ualink.npa_vm;
>         u32 addr_mode = adev->ualink.info->vpod.addr_mode;
> @@ -2755,6 +2756,7 @@ static void amdgpu_ualink_unmap_all_npa_addr(struct amdgpu_device *adev,
>         struct dma_fence *fence = NULL;
>         struct drm_exec exec;
>         u64 npa_addr, size;
> +       bool unmapped = false;
This is not needed. We have to unmap the NPA address only once in
Source-Aliasing mode.
So unmap it once and then just break out of the for loop.
So the break for Source-Aliasing mode can stay as is.
>         u32 remote_acc_id;
>         int r;
>
> @@ -2767,7 +2769,7 @@ static void amdgpu_ualink_unmap_all_npa_addr(struct amdgpu_device *adev,
>                 return;
>         }
>
> -       for_each_set_bit(remote_acc_id, exp_xa_node->importers_bitmap,
> +       for_each_set_bit(remote_acc_id, importers_bitmap,
>                          AMDGPU_UALINK_ACCEL_MAX) {
>                 if (addr_mode == AMDGPU_UALINK_ADDR_MODE_SOURCE_ALIAS)
>                         imp_entry = &exp_xa_node->importer_entries[0];
> @@ -2776,11 +2778,18 @@ static void amdgpu_ualink_unmap_all_npa_addr(struct amdgpu_device *adev,
>                 npa_addr = imp_entry->npa_addr;
>
>                 if (!amdgpu_ualink_check_conn_ready(adev, remote_acc_id,
> -                                       imp_entry->generation_count)) {
> +                                       imp_entry->generation_count))
>                         clear_bit(remote_acc_id,
>                                   exp_xa_node->importers_bitmap);
> +
> +               /* Unmap even if the importer's connection is gone, and walk
> +                * the caller's copy of the bitmap since the TLB shootdown has
> +                * already cleared the bits of such importers: the NPA VM is
> +                * local, and the BO and the NPA VA range(s) of every importer
> +                * in that copy are freed right after this.
> +                */
> +               if (addr_mode == AMDGPU_UALINK_ADDR_MODE_SOURCE_ALIAS && unmapped)
>                         continue;
> -               }
Again, this is not needed. Only the continue after
amdgpu_ualink_check_conn_ready() needs to be removed;

>
>                 dev_dbg(adev->dev,
>                         "UNMAP-NPA: Unmapping NPA:%llx, handle:%llx:%llx remote:%u pte:0x%llx\n",
> @@ -2798,8 +2807,7 @@ static void amdgpu_ualink_unmap_all_npa_addr(struct amdgpu_device *adev,
>                                 npa_addr, exp_xa_node->handle.handle_hi,
>                                 exp_xa_node->handle.handle_lo, remote_acc_id);
>
> -               if (addr_mode == AMDGPU_UALINK_ADDR_MODE_SOURCE_ALIAS)
> -                       break;
> +               unmapped = true;

This is also not needed as mentioned above.

Regards,

Mukul

>         }
>
>         r = amdgpu_vm_update_pdes(adev, vm, false);
> @@ -2915,7 +2923,8 @@ static void amdgpu_ualink_exp_cleanup_worker(struct work_struct *work)
>         amdgpu_ualink_send_tlb_shootdown(adev, exp_xa_node);
>
>         /* Unmap all NPA addresses for this BO from NPA VM */
> -       amdgpu_ualink_unmap_all_npa_addr(adev, exp_xa_node);
> +       amdgpu_ualink_unmap_all_npa_addr(adev, exp_xa_node,
> +                                        orig_importers_bitmap);
>
>         dev_dbg(adev->dev, "EXP-CLEANUP: handle:%llx:%llx Unpin BO, pin_count:%u, importers:%u\n",
>                 handle.handle_hi, handle.handle_lo, bo->tbo.pin_count,
> @@ -4243,7 +4252,8 @@ static void amdgpu_ualink_teardown_exp_xa_node(struct amdgpu_device *adev,
>                 AMDGPU_UALINK_ACCEL_MAX, importers_bitmap);
>
>         if (!bitmap_empty(importers_bitmap, AMDGPU_UALINK_ACCEL_MAX)) {
> -               amdgpu_ualink_unmap_all_npa_addr(adev, exp_xa_node);
> +               amdgpu_ualink_unmap_all_npa_addr(adev, exp_xa_node,
> +                                                importers_bitmap);
>
>                 /* Unlink importers and unpin the BO once per importer. */
>                 if (likely(!amdgpu_bo_reserve(bo, true))) {
>
> --
> 2.56.1
