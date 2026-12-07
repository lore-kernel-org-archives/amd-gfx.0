Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4071606A321
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 08:25:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eiPGo0uZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5DCF210E428;
	Mon,  7 Dec 2026 08:25:10 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013024.outbound.protection.outlook.com
 [40.93.201.24])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0A06910E32E;
 Mon,  7 Dec 2026 08:25:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mUelcMOOi1/oAK/sKVFLAGlgtxzFZuE5tKhboClpzUt/dCBJTIhrbQC0TZ5kFFVuzZ0Vi2SB9DsWD0aAfSvZTjtXmeWzCul0f2dEpR/3PcuWc0JmAozPEfrTKFtnkdu4tqdXX07k0lCZWKJ93hkwfobWSqkSFfLG/okkT7ronCnPZwUj1NOkbiGQoSuSQfsoQ1TOE7jmVuwpipZdl3gFrDMxDnQ7v7U0b9QroUjJTtnNouhMINDgJ7GTr13Ji9ULpfJCgpNA9MfW5Ka3aOh3rY0lgGKkLdmWTlRh8EOm5eTP+VGEckc8tMmOPL3oWQ5wzR9Q+SywI42P6CK1dBr8YQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lcyvK9faYukGgBALsY8vjJkCZaJ/2NalY15JZAhFqc8=;
 b=btHt1leQREoyV8/ds/m1dQZwpDNcUWVLKp6REg40N4DmzUgIqZbtk9DdVzN9AjYsvBL/P5JLlDK3ljxCWwLF8XiuCKpnLP0bTsxe7jcPqwJVmkQFwQriNtiGTn6fyfkJro38SUZ3F5BMUMpBIc8JyEuLbvY5N5EDj6WPpnSmn8dIEx7zgevQn56DYjefxSFjvK5t1BPwTxuZJ1Q8owgOaoPupsrFirbx+V2iyZyNX7w6ncc3FSGXWRagw64Hspuumg6v9BIeygrDBPIIkpTbedLXT7yH2VWHtu8dnynIXhsaBGaRh27qngE3L1wIPnVum4dP9NFDsZ5kqw4zpgvX+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lcyvK9faYukGgBALsY8vjJkCZaJ/2NalY15JZAhFqc8=;
 b=eiPGo0uZgp86XovvMXPyQ4VMh4gyxP3Q1bkSvedKD4s6cyNtdekFHYcvAHGFhrjREmOmHF1wJGz7O8l8Zj9Ti6EFUO6Vt8uZmBdyyLb1mKIM2baLG79Eb03ygzBpkWW9VtcsJWsfZhGH+iqpTNBvylvBpXTyicxQpy0AtD5wE2k=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by CY3PR12MB9579.namprd12.prod.outlook.com (2603:10b6:930:10a::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 08:25:00 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:25:00 +0000
Message-ID: <c07206c0-bf5c-459a-b4e1-529dc9ca1cf2@amd.com>
Date: Mon, 7 Dec 2026 09:24:54 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Revert "drm/ttm/pool: Try harder for beneficial orders"
To: Rogerio Lucas <rogeriolucas@gmail.com>,
 Natalie Vock <nat@pixelcluster.dev>,
 Arun Pravin <arunpravin.paneerselvam@amd.com>,
 Matthew Brost <matthew.brost@intel.com>
Cc: Huang Rui <ray.huang@amd.com>, Matthew Auld <matthew.auld@intel.com>,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, regressions@lists.linux.dev,
 stable@vger.kernel.org
References: <20261205024457.1581691-1-rogeriolucas@gmail.com>
 <20261205024457.1581691-2-rogeriolucas@gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261205024457.1581691-2-rogeriolucas@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR3P281CA0062.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:4b::11) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|CY3PR12MB9579:EE_
X-MS-Office365-Filtering-Correlation-Id: 3f43c01d-691d-4727-ce1a-08df543b9595
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|7416014|366016|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261009221227099003|261009223327099003|261009221727099003|261009220027099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: faMTfpoY/VeLpkMUziRR8g2Z5V94MzqLSXmtn9yxLCg36f9q+yhzCbE1aa+4JXvzMfZt5jCnWHUo1hUQJztJ1aUj3wgPSMFw8b3kMM/TxYjYj7V4zQ27P2X5buA2QR6de9vIZLIT//OIGikmNhyVfVOO5B3+r5ST+tjpbnX1gCPQIhYEZMPMZuNwTx42ZIq5iwGCeIsIrHj+nWnCWGGGYjb8N1w91HDruMJm3QyKNNeevHsW05U2H0ZtN5KNu08R/7gHa9QWSewk8co84cRWBhZFPxdCg3vYUOECiEqCak4kfA4In/uqKtf2sp0a5PSaxze+m2efeb2wwiYEEpy3V5trWAMacBA0thc1AXnnvvFpMLHPLU+9lpJUkAKv7hKx3EdLNgQnFmTcTW9KFrslZZ3iVW3xclCclTpCaOOuab/Dd0hLxlh7FgcVUNGu6KG35NSAer1evAP9duCDDCB/SMyYCM9r84eFKjteVI8KGm0FmbIQY40tZ2a0+8cpjGcbCBRRXzaTbRHo3Tpvofu8k9EBB67odBXH4wJ7j6bhmEMkKqucSS1AwYKmxv5ffI/Q5IDoY1DU7ti3fwvfkSn+mBQw9Vej4n3svi/0Ac6mgsMnvFii1Tb2stgyU2D5qE4nqEBXwquI4/cud3XYyy+zSQP5V+z+6lc/Fn8mh8SN9aY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(7416014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009221227099003)(261009223327099003)(261009221727099003)(261009220027099003)(261009223027099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SmJqclYrc3BEaytmMDY2cDJIblhZRlhLNGxPMFR6TjVqRjJLTlJ2eGdtUUp4?=
 =?utf-8?B?VDJqU05JVTc2RUdsUlJkWTdHcjhlSEd6cmVnTHRIMGphZFBlZHVjUWpFK2s0?=
 =?utf-8?B?RkxhU2Z4YWdPUHdBSjRqMmFuaklFa3Y4cWdzdVhuVXVLV2tRdFQzbVpHL1Va?=
 =?utf-8?B?aEZrS1FtcFA5MEU5SFZhVEFCdTVrWEthalJqYmtGd3Z3SklhWDgvWjdhWjRu?=
 =?utf-8?B?ckhORTBBUjhWZHZFZ1F5MTg2TjhaM1dNUFNpZklkenJEczBnZlF5dERSaWVm?=
 =?utf-8?B?YkRVTUtiNUplU2JLei9CQ0RxdHdoM0hvOEduQzhsMkQ2MlBkdC9jVzBjRm9s?=
 =?utf-8?B?U25IVzZ1bkJ4aDA2c3pTeEJ3RmpkbVByWExNUDZHRGdBTnZqZ1RkN1NVcUMz?=
 =?utf-8?B?MzNuY1h3RzdTSFFlRkUrVzBldnNLRkdUZ0NtZkVlemduWGVRK2hEWVgxbEJZ?=
 =?utf-8?B?eC9UOGdjaFJyVXVyVEM2U2JHQzFId1JObmpxNHF6bmEzS2dMeUJQMk95MEdv?=
 =?utf-8?B?WC9ZNzZkcTJSZ3lUSjJBNGpDeHdIL1hqMzVzSDBva2tqc1h1azZ3alp0NVpE?=
 =?utf-8?B?V3pJSXNUY0NGUUtGWEFkQndFd3p0dWVPR2s5ZndPOTVJRFVXWURndStjZUhJ?=
 =?utf-8?B?T0dNVnVHejE0UVVlbUpaTkllNEZrMmJKQSs4SUZwK1NINEdvMkwwTURlTG5u?=
 =?utf-8?B?RnNzWU1lV0dVeHVLd2g0TjYyU2J3QWRtcWhuMXJwSTlnYjFqTUpWR1d0RDRm?=
 =?utf-8?B?cU81UnVDeFIvMHM1Nm44d2J1YlN2aXZmUlM4aFdVUDUzSFd4cUNPY2NtVjEv?=
 =?utf-8?B?eWkyMVo5cEpkUG93b1BxSG5IWmJncE5XTFdFTEVuMGRuQmY2NHJBL0tRdi9H?=
 =?utf-8?B?Nk0xSEZFeW45L1BRcmlFWWloS0wrRW9BSk1RWHRMVzhwWm9uNWl3cDB6SWdK?=
 =?utf-8?B?UG03MWh3SENvTFRwWXVmUUM3ZXY0L1h5MzhWOFo2VFRnYVZFeWFqQlYrb1p1?=
 =?utf-8?B?YlBZckE0MXdHMHU4NUxTTkI3MGsyZ1ZSVFMwVXJBOGtKYUZlTkRwYTlrd0pI?=
 =?utf-8?B?V09vdVVRbGdvK1JVVjVLQmw4UEhkSWE3d0x4SDR5SHR2OW5rei9aL1VwRmNZ?=
 =?utf-8?B?ZnRKZE5Gc0NWNFhQdThQaGhYcTRJL3l4ZDNON1pFK0VzYXhDUzIyemdsUlFp?=
 =?utf-8?B?ZU5Xc1J1OThMd3E2Z200NWQvVnlKdVo1QlZPSStBNkVtaUVUY29uTU9yRGNp?=
 =?utf-8?B?dFdTN283NXdSNWpwampsZ24rMUVIOXAwYk9yeXlBdEU2cXdVOUhFajkzYXpL?=
 =?utf-8?B?SDRUNmtvVzNGZy9LKzVHMHdoUlFQODlsM2QxSnRVRnNRWmk5b0xWM2VlcmVq?=
 =?utf-8?B?NENPdnJNMVRIeDlieUdTV1VIL29BOUJ4cUh0UGZhb0NVSFFFaHRYTVNjSytq?=
 =?utf-8?B?dHhJWEcrclM0ZkhDaHlUWTlQVHZQSDgybWdCU2VDdUZITjk1NjZQVkZRTWxr?=
 =?utf-8?B?eTdOZ0J3UGdrQTUyazF6ajg0U2c3UUxqZE9IbXowWXJZd0VQU2ZBT3ZueUw5?=
 =?utf-8?B?bjdVYVVIY0c5NGwrNzY3WmxyQk5zdEdhRWxLVmF0VXJnYngrSmZFUjB6QXoz?=
 =?utf-8?B?ZkRPSWo3TXRodmJQYmpGTlhScDlBeWJNMzZpaGFNL1REM1lzeFpLemo5OVQ2?=
 =?utf-8?B?WDNpRHEzdTFGUTNaYUQ4clVMcmpaM3hld2crZU5GUVd4Tkd6Y1lTUDhUbEoy?=
 =?utf-8?B?T0VwZTYxWEdtdk9EQWFXS2ZvL0JGUTU1b1FRaVhsYVVZZ3VrZFFVRUJ6NEhU?=
 =?utf-8?B?M1ZsamFxQmxYelFHZWZ2ZHpmZFphU3lRVCtFRDlwUnRZZW9FNHZYbmg2WmFB?=
 =?utf-8?B?Uy92d0dQYmhjZ3J0WEZ6enIweTY0UnY0VXNmUzNSSVA2QndTZ05GckRUVEND?=
 =?utf-8?B?RC8zYnBFOXh0cmdJTDhBZmNHdUhWSEJkVG5heDB0aTBxejE4OXp6QlBWRi9w?=
 =?utf-8?B?VnZqWTR0SzlJOWc4bDYxTE8wRmRRR2UyNlh4K2hsczRnRFpOS2JwaEV0emY5?=
 =?utf-8?B?UlpFUUg0S2E3eWM4TXladDAxNVUxbVdwUUg5V0h1UFZRNW5IL213THFCeXZo?=
 =?utf-8?B?b2gvSGlROCtTc3RBTXZUQ1hqOGhPcURrcUpJVWNFU0dKUkEzR0E3YmoxOGdT?=
 =?utf-8?B?eGo5aWhLSnFXalQ1VkZuZkRXT3VLT0s3c2p1RS9HMzdKdGROQUxuUVNCeVdW?=
 =?utf-8?B?cHpJdW1JYmNxck94Nzdvc25vZG9oMzU1Z2NyYkRCYzVXeUxsRkorK2xTU0tG?=
 =?utf-8?Q?cnyqqs9ci5enuFTNVU?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f43c01d-691d-4727-ce1a-08df543b9595
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:25:00.2800 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lOLnDdkoMb0qWzs2FqP3lWMcU26DwjlEqPWOapq0LuKZMwxHOTjllc6Pvd1KXvV6
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY3PR12MB9579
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 03:44, Rogerio Lucas wrote:
> This reverts commit dd8dde5745eaf7509d5565d539d0c0bf4148bfe7.
> 
> With __GFP_RETRY_MAYFAIL instead of __GFP_NORETRY, an allocation at the
> beneficial order no longer fails fast when compaction cannot form a
> block. It enters direct reclaim and the reclaim/compaction retry loops,
> for every chunk of every new BO.
> 
> amdgpu sets the beneficial order to 2 MiB, and on APUs most BOs are
> system memory. On a Radeon 610M with fragmented memory, the compositor
> enters direct reclaim at order 9 from amdgpu_gem_create_ioctl(), and the
> cursor and window switching stall. Seen on distribution kernels, with
> kwin_wayland and plasmashell on 7.3-rc4 and with gnome-shell on 7.3.5:
> 87 direct reclaims in 15 s, all order 9 with gfp_flags 0x386dc2, the
> gnome-shell cgroup spending up to 514 ms of each second stalled on
> memory with its main thread running in reclaim and compaction rather
> than blocked.
> 
> With one page pinned per pageblock on 7.3-rc6, 64 order-9 allocations
> with the TTM flags took 12 ms at the median and up to 321 ms with this
> commit, against 0.1 ms without it. Each run reclaimed about 280 MiB
> directly, pushed about 0.4 GiB to swap, and the retries got one 2 MiB
> page in 128 attempts.

Clear NAK from my side. This is perfectly intended behavior for amdgpu.

Regards,
Christian.

> 
> Fixes: dd8dde5745ea ("drm/ttm/pool: Try harder for beneficial orders")
> Cc: stable@vger.kernel.org # v7.3+
> Cc: Matthew Brost <matthew.brost@intel.com>
> Cc: Christian Koenig <christian.koenig@amd.com>
> Cc: Huang Rui <ray.huang@amd.com>
> Cc: Matthew Auld <matthew.auld@intel.com>
> Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
> Cc: Alex Deucher <alexander.deucher@amd.com>
> Cc: dri-devel@lists.freedesktop.org
> Cc: amd-gfx@lists.freedesktop.org
> Signed-off-by: Rogerio Lucas <rogeriolucas@gmail.com>
> ---
>  drivers/gpu/drm/ttm/ttm_pool.c | 5 -----
>  1 file changed, 5 deletions(-)
> 
> diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
> index 1bf37023..48a7d5b6 100644
> --- a/drivers/gpu/drm/ttm/ttm_pool.c
> +++ b/drivers/gpu/drm/ttm/ttm_pool.c
> @@ -183,11 +183,6 @@ static struct page *ttm_pool_alloc_page(struct ttm_pool *pool, gfp_t gfp_flags,
>         if (order && beneficial_order && order != beneficial_order)
>                 gfp_flags &= ~__GFP_RECLAIM;
> 
> -       if (beneficial_order && order == beneficial_order) {
> -               gfp_flags &= ~__GFP_NORETRY;
> -               gfp_flags |= __GFP_RETRY_MAYFAIL;
> -       }
> -
>         if (!ttm_pool_uses_dma_alloc(pool)) {
>                 p = alloc_pages_node(pool->nid, gfp_flags, order);
>                 if (p) {
> --
> 2.56.1
> 

