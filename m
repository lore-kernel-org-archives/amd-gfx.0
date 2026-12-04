Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53AE1606A338
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 09:48:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=somWg9p/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E78B610E546;
	Fri,  4 Dec 2026 09:48:30 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012007.outbound.protection.outlook.com
 [40.107.200.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B231010E611
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 09:48:24 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tiKutUlvTKprO6LTWSRFqh6sw2PQ8djr+IWjMW2KxtSBiaiTicANSrH9c7fr6aSKRX8df9TMmBtHZgw3GkL/2Oy1uLk/p9F8JGeml7dhn+AFagv1Sz6bvse83qOeyOpWTehfk5fILmynz6wLUr2GIem/G1d4xCedH1snxttba149WyEc3Xw7inO7F6I7broJJZeaeVRinqiQlKYac2goR9FJ5zEsO8ZairGydBRPwnveNK4FZ6/wv4FtkpikrigLqbUU9SpQ90Ld5b2swPHndfiUwE3PFVNSXkfZWCDqS2lXE1W4yWk0/yU/FfjPGpf348Uh1U7KlXMWJN96w1Zlwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CLtZrpe+DBthygz9G9ZO3fAz224hu06PtCMTZMGt4/A=;
 b=MAwQTTJ81mSHtnzQi5GulWTTTjuzBxlZ2Fvo8YthLMkUetMGHNm9ym29zFWgILy3XPEPgLgushiN6Xqkpe716ZQZL+OuKqYzN2IQzGUXdnhxx9FPZ4AnT6pN+GBpij4ZT/l2oPXRz13/ex9Qwt+2aS+9+bUQa7rSzZhWinKlH2CKrAtzAVY9csv31lZNlaTmR8DrVAy+nUQyydhzmI+bzFSIu5ve5g4ZUn9muPXnu+cUTu+qNg9IhIJNkBEOABT9TmavGavQenHAVcSKmqKFTQQeIPzMktHthbAyXug+2giCsQ+tJjaILPpUe+dVJA1KXuJgp221ZAprfb9rptWs3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CLtZrpe+DBthygz9G9ZO3fAz224hu06PtCMTZMGt4/A=;
 b=somWg9p/p7HIlZjlfIjxM45JR8lpbeQFxNh/rqfe5WI/Sfkm1/2h7P3/f7cPOncW24cgmPlrdZHW6Hm6ArxxLzaY3u0GNFrEOBTqEfxy3UrSQ6XQ8jvJ2/F9x0BEj9UlrMkqoJzjs6KCNqSF+xFb0vg9M3q24Vhiw8enS3MYYiY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by SJ1PR12MB6364.namprd12.prod.outlook.com (2603:10b6:a03:452::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 09:48:20 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 09:48:19 +0000
Message-ID: <9886f457-3db8-401f-984e-108da91817b1@amd.com>
Date: Fri, 4 Dec 2026 10:48:15 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu: fix documentation about amdgpu.vm_update_mode
 parameter
To: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>,
 amd-gfx@lists.freedesktop.org
Cc: linux-doc@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Alex Deucher <alexander.deucher@amd.com>
References: <20261203205559.1035916-1-cascardo@igalia.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261203205559.1035916-1-cascardo@igalia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT4PR01CA0056.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:111::24) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|SJ1PR12MB6364:EE_
X-MS-Office365-Filtering-Correlation-Id: deabf914-2092-4df6-3a61-08df51ebba57
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|11063799006|261009223027099003|3023799007|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022075727099003|261026121527099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: m0OE4iPJYZgjFz2GShz6G0G83175QWZvVlnN0L7Cww4Y7TYR+Wfr1LNMNYUm8Pj5wZAW8GGqTvyofQZLG+jvnCimZP99l2JU81By5CsZrCFBVSArmWbMxAkXsyBrJtHU2WJnOb56kzs6wm3xDITPFTje5N09/j+KaFA4Tx95aQIGDJiZH+39PPPYvOm52TBg0otfjgNSyuO7TZr/j8s6MkNueMmeovTy2ylhC8T13LrK0lbjtVM88tdX4IMrKJ0/jfYbYAAdyTpYqQMm7XTGdHqso2Po5ZNXaibfFv57Y7wZZ8JoqkPgBCCGLLjQDYnzcRM6aD2QFPAcDzwFaM0J52JKFArat8nQG+8a3cq3RwnIgHFecpWmL+9eHGN/BVqLbAOZn9SXRoPUkzctu/aB06v9a/Onhi42RzqXOWiTvIBys4ecIlKF16x9vKMWWvcB/vltzmzE5BqaqVi1Z1RAtJJgndjaCCW/Ia6DLy/QBguN4fxt3d9r+zTZ7Tr/ZHWlxOu51EjxrotDEuZuXjfSktC0Jyn+Jcte9CTprgmbjL/jRWBo38nPmuqskjJhpVxX4Lgj6kwyf1EgBBDhUy3VYQNSzV9oXcgvio3WlLwBjSpHjQXu6AJaj9r6K8EXhPAMZuTxBqfGohEIpA79q2PZZgKsHV032Xu5aAEjHzZPnD4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(11063799006)(261009223027099003)(3023799007)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261026121527099003)(261021121427099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eXlUYzFkTzBqdllhVFRjV2t2ZEZUS3o2UklOb25mNWpGQ2cwTU9BWjcwdFd0?=
 =?utf-8?B?cFo0OWlhMmRyOW4yL3Fxekp2QWlhNXAxQm1TTERNbzQ3eFBVakEybEcyUHRk?=
 =?utf-8?B?S3BSZXFsZHAzcjhTMDhUZUdZVEZ4V0NOZWI3R2p6eVFmWUtseTB3RnlsdWQ5?=
 =?utf-8?B?SEU3RkZud0RxZVFWbjBDMm1sR3hueU4wRjc4d0duNU1yUitGbllReWFTcEpE?=
 =?utf-8?B?NHF1b0lkcTlzaC9iaUFYTmJqRGc0NkRrTGdQdlQ0d3B4RUpGRjUzby9tdVZp?=
 =?utf-8?B?d3I5NFBvWSs0UjZyd3JGUElVYXhGVS91Q0VhUmU5T01XYkZnUjhFTlJoNzZJ?=
 =?utf-8?B?WFZjcW9STnNSbVdHL0JqUjZhUmZ6WWdvQ3Z3cGd2MTVQRGg5ZmlTQUx5aVNL?=
 =?utf-8?B?WmVaeTVFYVM3eHNpVUoyd3ZWQ3F2V05vK0dQdUtUdHZoVUd3TFBvYmpKN2Vp?=
 =?utf-8?B?RmhNQUMzSzNpNEZabGQ4VFF5SENOampaaUdZL2EydU0rU042cjNQamQ0TXFK?=
 =?utf-8?B?dzRudDZHdGxDa2F4L0hiM045c2pwMDQyc2wreXU2Uk90UXdwckFKajZ1NTRK?=
 =?utf-8?B?dnl6eXNWYzJZL2Q2ZlVSdHRnNXBNUHZuZ3ZPSFo5aVJiVkI4TytabDJBbHNs?=
 =?utf-8?B?MHZXSTMwYXA3SjRFbHorL1NRMkJaYjVzN3JLdEs3VVRSb2t6TzBBZW5IOW1t?=
 =?utf-8?B?K1VjQUxFcEo0d09sTnpWWExNVFJjbk1kMWFNVTlUVjQvTXFrVWp3enJSK2dG?=
 =?utf-8?B?djRscTlialgzMkxYU2xLZUpRNjNlczJIbkdEZy9zZjhpTjl1N3NhcGdTTXpY?=
 =?utf-8?B?SkNtNUttQlJCUm5YeTROUjlZMXFCS0ZtY1JkUHhPU3QyZmU5dmxhUE9CVjMz?=
 =?utf-8?B?ZEh6TDJxbmZhLzNlbDhsWmFDS1hUL2YrRzROdHVxYzZ4Vk1CaXBQbFpuYlZu?=
 =?utf-8?B?M2YyMjhDUVpTQld6bk9ETlJnT3ZjQXEzdVl5aTNhazJNc082dG1ndit0cmJN?=
 =?utf-8?B?Z0YxcXNBMTZ0VUt6T0dDWEVXODg1bDZtNE96WDlMZFJIa2VlNEhYbUExajJ5?=
 =?utf-8?B?Y0R1UFhGUVNCa0ZrbVArRGZOSVdPSEJhc1R0eUdGZVBXbXJ5YjJON1BOVkNU?=
 =?utf-8?B?dEFZZFk3bmJ0MEo0QUNMOGxuMy9KNXYxOGxIdXpuek1jOFZEQk94WU5WclR2?=
 =?utf-8?B?ZlZaaC84aVFRYVErWHFUYnk3cXg5T2dNWkFDWGYrcEMwVitBeTR4dTQwU1FZ?=
 =?utf-8?B?djdnSS9SSWV2Q3kyUG90Znc2YTJwQmN4amd0ZlJ6UEMrSGpxYzZyVEJYNGtN?=
 =?utf-8?B?c1YxdXc3MFpDY2kycTZuL29xVThhRkw3amhqUkpVSGMycTY2aDZJVGFJR1Jx?=
 =?utf-8?B?VzRlOHdvcGVuaFFKM2N3RzhsM2VkTTJycXlZR2NvS0FyZzZsbjFMVUR6Wis1?=
 =?utf-8?B?MFd3MXEyMXIyUHpJWklIaGRPYWw5R0ZBTzFqQUJsN0NobVltZk9rdVFEOUhH?=
 =?utf-8?B?d1JVaHFUVmt0U1V3a3d4ZWpqeThsNVMrSXVBK2pxMng5U092QXdIbEp5Q1NM?=
 =?utf-8?B?czMwNFNIL1J6RHl1eTFreVZPNFJsK1lHdGJuRGpFNXF5UkhpUWlTR2UwZjgz?=
 =?utf-8?B?SUp3UTN2MUxBWG9velE5REJ0aVpKRWtBdStBZzF5OHpZSnlEMWlHMHp6eXZY?=
 =?utf-8?B?TUF4MTgyek9RM0FUbTAwVmVZaFFPUEkzVDFLVmFDbU51ZkZWZmxicTRyY3FP?=
 =?utf-8?B?cTdSdU9qcnVvZzVTK2xpZGRVbzlrNCs3WThjN3NlMTRROTk3VDBRQ1ZHTk5Y?=
 =?utf-8?B?OWVLMk1vd0FTV1ZnYU9ZQUlkY0x4Mm1HUU5tUkFYUXJKckZMZytoVGxxU2R6?=
 =?utf-8?B?NW4zdUh2QUNiTmNFNGNzVG5QSE9zbkl6Y2pRWHRJSVVWdXc2dHp2c2FtNWF0?=
 =?utf-8?B?SHVUU3RySVVGajZXWlZTMEVMbkE5WFQ5NDJFNmtuWmJCaStKZWhXQVB2bkJC?=
 =?utf-8?B?SjB6VTVWdTY2cTNpMzBDS1cvd0J3VGJhUHBsTVB4OFd2WTh0azZmSG9Lam5L?=
 =?utf-8?B?SEVmbTJQRnZOU3RXVHo5R0F6aEJwazNDdUVpeXV2d1hJZGxnd1BjS3Q4eDFL?=
 =?utf-8?B?cGVUUHVKd1NVQUJWRk55aEFCUStySXpWS2x4OElIWTVVSnpXMlVpZm5xVEhB?=
 =?utf-8?B?SWlaRnE2RUhYMjlUMFNEMno5QUhqSXBHVXpBalZqM2JiaXNpd2FXWXB5SGFL?=
 =?utf-8?B?dUttVVZQaTRvT0F3aXBVZVorZHpzeDBaUWpUUzA3VDJLWFYrVmZ6VzdjU3p6?=
 =?utf-8?B?VG9BQW4wajMxRmdUNjNKRVc3WlhXQ215OTRrNUlqbUtuQmplUnpSdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: deabf914-2092-4df6-3a61-08df51ebba57
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 09:48:19.7558 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CSGUDzfQfLkew3SjR32RT+JUK5fyVPht4HdufnSUold13I9fvvy3Vcvh5tGAD1an
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6364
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

On 12/3/26 21:55, Thadeu Lima de Souza Cascardo wrote:
> The documentation implied that any non-zero value would make the VM use
> the CPU for updates, which is not correct.
> 
> Fixes: 23808afc61a8f ("Documentation: add a page on amdgpu debugging")
> Signed-off-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
> ---
>  Documentation/gpu/amdgpu/debugging.rst | 11 +++++++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
> 
> diff --git a/Documentation/gpu/amdgpu/debugging.rst b/Documentation/gpu/amdgpu/debugging.rst
> index ac914d524741..5e742ec38376 100644
> --- a/Documentation/gpu/amdgpu/debugging.rst
> +++ b/Documentation/gpu/amdgpu/debugging.rst
> @@ -17,8 +17,15 @@ number of options module parameters:
>  
>  `vm_fault_stop` - If non-0, halt the GPU memory controller on a GPU page fault.
>  
> -`vm_update_mode` - If non-0, use the CPU to update GPU page tables rather than
> -the GPU.
> +`vm_update_mode` - Use the CPU to update GPU page tables rather than the GPU.
> +Valid values are:
> +
> +- -1 (the default): on large BAR systems, use CPU to update GPU page tables
> +  for Compute only, otherwise never.
> +- 0: never use CPU to update GPU page tables.
> +- 1: use CPU to update GPU page tables for Graphics only.
> +- 2: use CPU to update GPU page tables for Compute only.
> +- 3: use CPU to update GPU page tables for both Graphics and Compute.

We should probably add a warning that CPU based updates should only be used for testing and are not validated on almost all HW.

AMD should probably re-consider using it for the few compute use cases were it was added for, the whole concept of the KFD is about to be deprecated.

Regards,
Christian.

>  
>  
>  Decoding a GPUVM Page Fault

