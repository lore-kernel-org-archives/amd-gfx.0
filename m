Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01DB1606A322
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 01:00:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nS2iHcJp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4295F10EB92;
	Fri,  4 Dec 2026 01:00:47 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010006.outbound.protection.outlook.com [52.101.201.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 882E310E358;
 Fri,  4 Dec 2026 01:00:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vUrl8VsEBlWYQRRAED5YMFtg/zMoRuCHqbaRYSgiX4vPcSgvhYTwuO+USaJa6HIDf+acWFLlTJmsQ1pMtGNc4EB8kUT3dYv0XLt5wD1iIZpTfkWHVpRbFrkM1oOwO9C5Gw3QHa/PQzH1JlrZjGPUf0yruLzXCBvADGk4/dxgT9WOebxi5kXcvGZAsoipiZjXzuSDZljaOeWJA56XwdvyvM9YvefKIW7sf4zuvoaVMwAvpBFMwSZi7Za27fkz2XoJJvmCm79W1iq/Kni1m6frL6u4EvGg8nO4x4ZyyvJM5l4ZTwq0YJCnUkbc6r+o3mcNvGYvWtC7OtZpMgnmV3GT4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FWSy/r7BpnB6OPWCndyw+Fzv/Tnjo8FO7VmUmuB2rk4=;
 b=Sdc+9u962wvwX1Z2U8+zUAdlSDWchMtZrci9Ku79ocLA6xDUpNjr5zCpcu9S9tKupiFNI+hydkObY0G0IfLtZmCcON0q/j5xgiJLBQJ5zv6fKf24hA1BVaBzG/r+DTRGvhDPzr1VvO5t841AGV4YK9IpcFVCdKEJK2RBSjPHAxnig35rKA7zD8BIlImNEsKL9FpuZYP9X7qkixAt+XkpTMz/52LhA5r1UZGSKt8fsjIzRozl/VTP7tt4yPAiKNg0xIkr065BvdSMwy5fHt5bQLNIidgyMiVGntF2CSd0cY4dr5cJrrvDWfu+p8YI7lp2yBHKIqEopzTB9XANxetmYQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FWSy/r7BpnB6OPWCndyw+Fzv/Tnjo8FO7VmUmuB2rk4=;
 b=nS2iHcJpDQ8DrTISgW3XFocpF+2t62o+GQ239NiIbPANFi9nY0cfrP2rCVvXRkxj/VrIjuaqJzoM5Z85yBZi2ytgjwonwMkjF0Xozi+zRgplVKwzgueY0LCiUoRUc8HlhL6qGTa3TOG4VgWWIXcm4jdl0sKw0ihFj9PQuoAmlFo=
Received: from CH2PR08CA0006.namprd08.prod.outlook.com (2603:10b6:610:5a::16)
 by LV2PR12MB5846.namprd12.prod.outlook.com (2603:10b6:408:175::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 01:00:32 +0000
Received: from CH3PEPF0002457C.namprd04.prod.outlook.com
 (2603:10b6:610:5a:cafe::6f) by CH2PR08CA0006.outlook.office365.com
 (2603:10b6:610:5a::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Fri, 4
 Dec 2026 01:00:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CH3PEPF0002457C.mail.protection.outlook.com (10.167.252.22) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 01:00:32 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 19:00:32 -0600
Received: from [10.254.92.220] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 3 Dec 2026 19:00:31 -0600
Message-ID: <375a46ef-6e0d-4505-a232-213815468f90@amd.com>
Date: Thu, 3 Dec 2026 20:00:26 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/amd/display: Disallow idle on cursor update during
 ISM hysteresis
To: =?UTF-8?Q?Cl=C3=A1udio_Forain?= <claudioforain@gmail.com>
CC: <amd-gfx@lists.freedesktop.org>, <harry.wentland@amd.com>,
 <alexander.deucher@amd.com>, <ray.wu@amd.com>, <alex.hung@amd.com>,
 <superm1@kernel.org>, <siqueira@igalia.com>,
 <dri-devel@lists.freedesktop.org>
References: <20261109230147.16302-1-claudioforain@gmail.com>
 <20261116001151.28754-1-claudioforain@gmail.com>
 <CAOKbSHSF6GDdoQze6bN32D8pKASjH6LUHzHJDhOzcbGidO0yeA@mail.gmail.com>
 <5365e2c1-55ce-4681-b493-c2ce3ea50846@amd.com>
 <CAOKbSHRaXX7-aBX5fLVT=np1wU2nYueLKWyxNek40O2ahKuYvA@mail.gmail.com>
Content-Language: en-US
From: Leo Li <sunpeng.li@amd.com>
In-Reply-To: <CAOKbSHRaXX7-aBX5fLVT=np1wU2nYueLKWyxNek40O2ahKuYvA@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PEPF0002457C:EE_|LV2PR12MB5846:EE_
X-MS-Office365-Filtering-Correlation-Id: 853364e3-bb1e-46f6-19f0-08df51a1ff52
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|42112799006|18002099003|22082099003|56012099006|261026140227099003|261026121527099003|10067099003|261021123027099003|261022075727099003|261021121427099003|261102123227099003|261022105027099003|261028144727099003|261009221727099003|261009220027099003|261009221227099003|261009223327099003|261009223027099003|11063799006|5023799004|4143699003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: JwcWCqgMciJigUyT3cbMwT+TTEsbrkl0qi7BHLPbp9jIunL4D6OFOdgXnSaGkQAVBu7jjME/vi5D98ggi8J/nyi8i2+04qXMNvaUsPXrdy2xfX7YUZCKlcLvzlDrlZiSmf3KjKBINH7Ym5aHw+LjAUD5RsBQBXq3sw5RtYbBJ9ALLStWsfs2w//4NVqDiZphFM3eit7AGYLbQdnuVQNizu0JMJuxrwVCFgxtCk654tjhbITLQ1HwLB/E102gZq4XfxTx+ttX8H9k0iAlQewy1KDwH8DtF4oRkbgCcSASZ0zPqB2KDhIgVRE3dPUfRSIUXSWTqm8NFuFAk9mez3VPmAPA/EHlvhVIbPbzFkMsY3te4mTt2IZfoTQDU2uQUW3tI0LX84TUe9kvAWefdHgqPD9KVYEJdJnVBtoppLvczWBlXjHdK8wAEbNnvLZDbPnm4BlKRgV+UnMHMay8JPxc4cr4N2RR+r4nd6K+eWqp7+2RC0G/JiU5i+lEiEikeuOkmvT+RGjL9rymcVOZP8C4hMQLLPH8dPz79XTLNtXdKxbwbZZNdsBBnm05BjggtIVU8L51wpjC1Z4xTVY+P3phw6jhTGJhXCB4VIwtrptTUMwTpBzRWhoovBc1rXFKebAvr+ZyFmTt37er9PB0HJdaXQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(42112799006)(18002099003)(22082099003)(56012099006)(261026140227099003)(261026121527099003)(10067099003)(261021123027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261022105027099003)(261028144727099003)(261009221727099003)(261009220027099003)(261009221227099003)(261009223327099003)(261009223027099003)(11063799006)(5023799004)(4143699003)(13003099007)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: yfLb14jGTtdDffd4ML+tGlnhkUC+FlxzKOKUcYQVVSOyMo4o3OU8qgyCcd1S6piYIQGrWdjHe58+8QQ1wJuyOHxovyI4EuVlnLEWkF/Oc/ivRnpt9PiaCCdGf77iarg4chxPZY4TdpAgF2/is6Qz9VSaSWZW7+L5uQwVH+BQOa5p4fuj3n/ppKEMYWo/0Mnqo7HTcLlojkhkRycrYCf7gGPxlZNDfyAiyq47vgukml8W4UBrB3KWYlb6uEbmZVrDq9XMbBNYc51v68pWSJMpt0wjHRbAAu+OMTgNUYMbFFDEt+7WiLnfycKHfe5l3ZP3Mc7i67F7UEJKc71QFUKc8AMkyWfsN+NjvUg1OpHLX8fHMlYimGiRy73dJV1uWogjcNiSc4WoNwBn2eyXSHU+jnDWqT7FUL93gRo+FP3izdYAAiAatAfDO1ZgUL7561gV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 01:00:32.4732 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 853364e3-bb1e-46f6-19f0-08df51a1ff52
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH3PEPF0002457C.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5846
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 2026-12-03 15:14, Cláudio Forain wrote:
> Thanks for the reply! So does that mean I should close the issue, and that this will be fixed in another way? Thanks!

I'll merge this change, but it may be replaced with a broader fix in the future.
- Leo
> 
> On Thu, Dec 3, 2026 at 1:22 PM Leo Li <sunpeng.li@amd.com <mailto:sunpeng.li@amd.com>> wrote:
> 
> 
> 
>     On 2026-12-03 07:36, Cláudio Forain wrote:
>     > Hello, just bumping this, double-checking if there isn't anything missing for this submission. Thanks!
> 
>     Hi Cláudio, thanks for the change.
> 
>     There's some internal discussions going on with how amdgpu_dm should handle IPS, so this may end up looking different in the future.
>     For now, this fix makes sense to me.
> 
>     Reviewed-by: Leo Li <sunpeng.li@amd.com <mailto:sunpeng.li@amd.com>
>     >
>     > On Sun, Nov 15, 2026 at 6:14 PM Claudio Forain <claudioforain@gmail.com <mailto:claudioforain@gmail.com> <mailto:claudioforain@gmail.com <mailto:claudioforain@gmail.com>>> wrote:
>     >
>     >     [Why]
>     >     Idle optimizations are HW-wide, but the Idle State Manager (ISM) runs per
>     >     CRTC. With two displays, a static CRTC's ISM reaches OPTIMIZED_IDLE and
>     >     allows idle optimizations while another CRTC is receiving legacy cursor
>     >     updates, which hold no vblank reference. The cursor CRTC's ISM then sits in
>     >     HYSTERESIS_WAITING, and BEGIN_CURSOR_UPDATE only moves it to
>     >     HYSTERESIS_BUSY without touching idle.
>     >
>     >     Every cursor update then calls dc_stream_program_cursor_attributes(),
>     >     which exits and re-enters idle through synchronous DMUB commands. On DCNs
>     >     that set debug.exit_idle_opt_for_cursor_updates,
>     >     dc_stream_program_cursor_position() does the same, for up to four DMUB
>     >     commands per cursor update under dc_lock. On Xorg with an RX 9070 XT
>     >     (DCN401) the cursor visibly speeds up and slows down.
>     >
>     >     ISM tracing on v7.3.3 while moving the cursor: of 12675 cursor updates that
>     >     started in HYSTERESIS_WAITING, 9172 ran with idle allowed; none of the 866
>     >     that started in FULL_POWER_RUNNING did, as vblank was enabled there.
>     >
>     >     [How]
>     >     When BEGIN_CURSOR_UPDATE moves a CRTC from HYSTERESIS_WAITING to
>     >     HYSTERESIS_BUSY, disallow idle. The CRTC's hysteresis timer, re-armed on
>     >     END_CURSOR_UPDATE, allows idle again once the cursor stops. Only idle is
>     >     touched; static screen optimizations are left alone. FULL_POWER states
>     >     are not changed: no timer is pending there that would allow idle again.
>     >     The change is not DCN specific, as the cursor attributes path exits idle
>     >     on every DCN.
>     >
>     >     With this change, the same trace shows none of 22732 cursor updates
>     >     running with idle allowed, and idle is allowed again once the cursor
>     >     stops. Static desktop GPU power is unchanged (25.9 W average over 40 s,
>     >     with and without the change).
>     >
>     >     Add KUnit tests for the veto and for FULL_POWER_RUNNING leaving idle
>     >     untouched.
>     >
>     >     Fixes: 754003486c3c ("drm/amd/display: Add Idle state manager(ISM)")
>     >     Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6115 <https://gitlab.freedesktop.org/drm/amd/-/issues/6115> <https://gitlab.freedesktop.org/drm/amd/-/issues/6115 <https://gitlab.freedesktop.org/drm/amd/-/issues/6115>>
>     >     Link: https://gitlab.freedesktop.org/drm/amd/-/issues/4906 <https://gitlab.freedesktop.org/drm/amd/-/issues/4906> <https://gitlab.freedesktop.org/drm/amd/-/issues/4906 <https://gitlab.freedesktop.org/drm/amd/-/issues/4906>>
>     >     Assisted-by: Claude:claude-opus-5-5
>     >     Signed-off-by: Claudio Forain <claudioforain@gmail.com <mailto:claudioforain@gmail.com> <mailto:claudioforain@gmail.com <mailto:claudioforain@gmail.com>>>
>     >     ---
>     >
>     >     Notes:
>     >         v2:
>     >         - New approach. v1 allowed idle only when every CRTC was idle, which read
>     >           other CRTCs' state under only dc_lock, could leave idle disallowed for
>     >           good after a CRTC was enabled or resumed static, and broke the ISM KUnit
>     >           commit tests (all found by the sashiko.dev <http://sashiko.dev> <http://sashiko.dev <http://sashiko.dev>> review). v2 keeps the
>     >           per-CRTC model: it only disallows idle when a cursor update starts on a
>     >           CRTC in hysteresis, and that CRTC's own timer allows it again. No other
>     >           CRTC's state is read.
>     >         - Call dc_allow_idle_optimizations() directly rather than
>     >           dm_ism_commit_idle_optimization_state(), which would also toggle the
>     >           PSR/Replay static screen events on every cursor update. The veto shows
>     >           in the amdgpu_dm_ism_event trace as HYSTERESIS_WAITING ->
>     >           HYSTERESIS_BUSY on BEGIN_CURSOR_UPDATE, and in the DC IPS log with
>     >           dm_ism_dispatch_power_state as the caller.
>     >         - Add KUnit tests.
>     >
>     >         v1: https://lore.kernel.org/r/20261109230147.16302-1-claudioforain@gmail.com/ <https://lore.kernel.org/r/20261109230147.16302-1-claudioforain@gmail.com/> <https://lore.kernel.org/r/20261109230147.16302-1-claudioforain@gmail.com/ <https://lore.kernel.org/r/20261109230147.16302-1-claudioforain@gmail.com/>>
>     >
>     >         AI assistance: Claude Code (claude-opus-5-5) helped me trace the ISM and
>     >         idle interaction, wrote the ftrace capture and analysis scripts, and
>     >         drafted the code change, the KUnit tests and this changelog. I reviewed
>     >         all of it and ran the traces, power measurements and KUnit tests myself.
>     >         Before sending, I ran a local Sashiko review (with Claude) on v2. It
>     >         found a KUNIT_ASSERT inside a scoped_guard, a redundant
>     >         idle_optimizations_allowed check with a test that could not fail, and
>     >         a changelog that understated which DCNs are affected; all are fixed here.
>     >
>     >         Tested:
>     >         - RX 9070 XT (DCN401), Xorg, two DP displays (240 Hz, and 60 Hz rotated),
>     >           patch applied to v7.3.3: the ISM traces in the changelog, plus after
>     >           DPMS off/on and after a modeset of the 60 Hz display. In both, idle was
>     >           allowed again after the cursor stopped and no cursor update ran with
>     >           idle allowed.
>     >         - ISM KUnit suite on amd-staging-drm-next (UML): all pass.
>     >
>     >         Not tested:
>     >         - Suspend/resume: CONFIG_SUSPEND is not set on this machine, so I could
>     >           not test it as I said I would in the v1 thread.
>     >         - Other DCNs and APUs. With IPS, idle now stays off for the hysteresis
>     >           window while the cursor moves instead of being exited and re-entered on
>     >           every update; I have not measured the power impact there.
>     >         - PSR/Replay panels and Wayland compositors.
>     >
>     >      .../drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c |  17 +++
>     >      .../amdgpu_dm/tests/amdgpu_dm_ism_test.c      | 110 ++++++++++++++++++
>     >      2 files changed, 127 insertions(+)
>     >
>     >     diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c
>     >     index 127eaba4de..21eeae66cb 100644
>     >     --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c
>     >     +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_ism.c
>     >     @@ -401,6 +401,23 @@ static enum amdgpu_dm_ism_event dm_ism_dispatch_power_state(
>     >                             mod_delayed_work(system_dfl_wq, &ism->delayed_work,
>     >                                              nsecs_to_jiffies(delay_ns));
>     >                     break;
>     >     +       case DM_ISM_STATE_HYSTERESIS_BUSY:
>     >     +               /*
>     >     +                * Idle optimizations are HW-wide, so another CRTC's ISM may have
>     >     +                * allowed them while this CRTC was still in hysteresis. Every
>     >     +                * cursor update would then exit and re-enter idle through DMUB.
>     >     +                * Disallow idle when a cursor update starts here; this CRTC's
>     >     +                * hysteresis timer, re-armed on END_CURSOR_UPDATE, allows it
>     >     +                * again once the cursor stops. Only idle is touched, not static
>     >     +                * screen optimizations.
>     >     +                */
>     >     +               if (ism->previous_state == DM_ISM_STATE_HYSTERESIS_WAITING) {
>     >     +                       struct amdgpu_crtc *acrtc = ism_to_amdgpu_crtc(ism);
>     >     +                       struct dc *dc = drm_to_adev(acrtc->base.dev <http://base.dev> <http://base.dev <http://base.dev>>)->dm.dc;
>     >     +
>     >     +                       dc_allow_idle_optimizations(dc, false);
>     >     +               }
>     >     +               break;
>     >             case DM_ISM_STATE_OPTIMIZED_IDLE:
>     >                     sso_delay_ns = dm_ism_get_sso_delay(ism, acrtc_state->stream);
>     >                     if (sso_delay_ns > 0) {
>     >     diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_ism_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_ism_test.c
>     >     index a9c6485e2a..6c51129826 100644
>     >     --- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_ism_test.c
>     >     +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_ism_test.c
>     >     @@ -1375,6 +1375,114 @@ static void dm_test_ism_commit_disallows_idle_on_timer_aborted(struct kunit *tes
>     >             amdgpu_dm_ism_flush(&acrtc->ism);
>     >      }
>     >
>     >     +/*
>     >     + * Config and history shared by the cursor tests below: a non-zero idle-allow
>     >     + * delay parks the FSM in HYSTERESIS_WAITING, and sso_num_frames = 0 lets the
>     >     + * timer cascade straight to OPTIMIZED_IDLE_SSO.
>     >     + */
>     >     +static const struct amdgpu_dm_ism_config dm_ism_test_cursor_config = {
>     >     +       .filter_num_frames = 5,
>     >     +       .filter_entry_count = 3,
>     >     +       .activation_num_delay_frames = 10,
>     >     +       .filter_history_size = 8,
>     >     +       .filter_old_history_threshold = 0,
>     >     +       .sso_num_frames = 0,
>     >     +};
>     >     +
>     >     +/**
>     >     + * dm_test_ism_cursor_in_hysteresis_disallows_idle - cursor vetoes foreign idle
>     >     + * @test: KUnit test context
>     >     + *
>     >     + * Idle optimizations are HW-wide; here another CRTC is modelled as having
>     >     + * allowed them while this CRTC waits in HYSTERESIS_WAITING. A cursor update
>     >     + * (BEGIN_CURSOR_UPDATE -> HYSTERESIS_BUSY) must disallow idle so that cursor
>     >     + * programming does not exit and re-enter idle per update. END_CURSOR_UPDATE
>     >     + * must re-arm the hysteresis timer without re-allowing, and the timer must
>     >     + * allow idle again.
>     >     + */
>     >     +static void dm_test_ism_cursor_in_hysteresis_disallows_idle(struct kunit *test)
>     >     +{
>     >     +       struct amdgpu_device *adev;
>     >     +       struct amdgpu_crtc *acrtc = alloc_test_acrtc(test, &adev);
>     >     +       struct amdgpu_dm_ism_config config = dm_ism_test_cursor_config;
>     >     +       struct dc_stream_state *stream;
>     >     +
>     >     +       stream = setup_commit_test(test, acrtc, &config);
>     >     +       setup_idle_delay_history(&acrtc->ism, stream);
>     >     +
>     >     +       scoped_guard(mutex, &adev->dm.dc_lock) {
>     >     +               amdgpu_dm_ism_commit_event(&acrtc->ism,
>     >     +                                          DM_ISM_EVENT_ENTER_IDLE_REQUESTED);
>     >     +               KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state,
>     >     +                               (int)DM_ISM_STATE_HYSTERESIS_WAITING);
>     >     +
>     >     +               /* Another CRTC's ISM allowed HW-wide idle. */
>     >     +               adev->dm.dc->idle_optimizations_allowed = true;
>     >     +
>     >     +               amdgpu_dm_ism_commit_event(&acrtc->ism,
>     >     +                                          DM_ISM_EVENT_BEGIN_CURSOR_UPDATE);
>     >     +               KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state,
>     >     +                               (int)DM_ISM_STATE_HYSTERESIS_BUSY);
>     >     +               KUNIT_EXPECT_EQ(test, dm_ism_test_idle.calls, 1);
>     >     +               KUNIT_EXPECT_FALSE(test, dm_ism_test_idle.last_allow);
>     >     +               KUNIT_EXPECT_FALSE(test, adev->dm.dc->idle_optimizations_allowed);
>     >     +
>     >     +               amdgpu_dm_ism_commit_event(&acrtc->ism,
>     >     +                                          DM_ISM_EVENT_END_CURSOR_UPDATE);
>     >     +               KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state,
>     >     +                               (int)DM_ISM_STATE_HYSTERESIS_WAITING);
>     >     +               KUNIT_EXPECT_TRUE(test, delayed_work_pending(&acrtc->ism.delayed_work));
>     >     +               KUNIT_EXPECT_EQ(test, dm_ism_test_idle.calls, 1);
>     >     +               KUNIT_EXPECT_FALSE(test, adev->dm.dc->idle_optimizations_allowed);
>     >     +
>     >     +               /* Run the hysteresis timer's event by hand. */
>     >     +               cancel_delayed_work(&acrtc->ism.delayed_work);
>     >     +               amdgpu_dm_ism_commit_event(&acrtc->ism,
>     >     +                                          DM_ISM_EVENT_TIMER_ELAPSED);
>     >     +               KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state,
>     >     +                               (int)DM_ISM_STATE_OPTIMIZED_IDLE_SSO);
>     >     +               KUNIT_EXPECT_EQ(test, dm_ism_test_idle.calls, 2);
>     >     +               KUNIT_EXPECT_TRUE(test, dm_ism_test_idle.last_allow);
>     >     +               KUNIT_EXPECT_TRUE(test, adev->dm.dc->idle_optimizations_allowed);
>     >     +       }
>     >     +
>     >     +       amdgpu_dm_ism_flush(&acrtc->ism);
>     >     +}
>     >     +
>     >     +/**
>     >     + * dm_test_ism_cursor_in_full_power_leaves_idle - FULL_POWER cursor is a no-op
>     >     + * @test: KUnit test context
>     >     + *
>     >     + * A CRTC in FULL_POWER_RUNNING has no pending hysteresis timer that would
>     >     + * allow idle again, so a cursor update there must not disallow idle;
>     >     + * otherwise idle could stay off after the cursor stops.
>     >     + */
>     >     +static void dm_test_ism_cursor_in_full_power_leaves_idle(struct kunit *test)
>     >     +{
>     >     +       struct amdgpu_device *adev;
>     >     +       struct amdgpu_crtc *acrtc = alloc_test_acrtc(test, &adev);
>     >     +       struct amdgpu_dm_ism_config config = dm_ism_test_cursor_config;
>     >     +
>     >     +       setup_commit_test(test, acrtc, &config);
>     >     +       adev->dm.dc->idle_optimizations_allowed = true;
>     >     +
>     >     +       scoped_guard(mutex, &adev->dm.dc_lock) {
>     >     +               amdgpu_dm_ism_commit_event(&acrtc->ism,
>     >     +                                          DM_ISM_EVENT_BEGIN_CURSOR_UPDATE);
>     >     +               KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state,
>     >     +                               (int)DM_ISM_STATE_FULL_POWER_BUSY);
>     >     +               amdgpu_dm_ism_commit_event(&acrtc->ism,
>     >     +                                          DM_ISM_EVENT_END_CURSOR_UPDATE);
>     >     +               KUNIT_EXPECT_EQ(test, (int)acrtc->ism.current_state,
>     >     +                               (int)DM_ISM_STATE_FULL_POWER_RUNNING);
>     >     +
>     >     +               KUNIT_EXPECT_EQ(test, dm_ism_test_idle.calls, 0);
>     >     +               KUNIT_EXPECT_TRUE(test, adev->dm.dc->idle_optimizations_allowed);
>     >     +       }
>     >     +
>     >     +       amdgpu_dm_ism_flush(&acrtc->ism);
>     >     +}
>     >     +
>     >      /**
>     >       * dm_test_ism_exit_from_optimized_idle_disallows_idle - leaving OPTIMIZED_IDLE
>     >       * @test: KUnit test context
>     >     @@ -1615,6 +1723,8 @@ static struct kunit_case dm_ism_test_cases[] = {
>     >             KUNIT_CASE(dm_test_ism_commit_allows_idle_on_optimized_idle),
>     >             KUNIT_CASE(dm_test_ism_commit_enables_sso_on_optimized_idle_sso),
>     >             KUNIT_CASE(dm_test_ism_commit_disallows_idle_on_timer_aborted),
>     >     +       KUNIT_CASE(dm_test_ism_cursor_in_hysteresis_disallows_idle),
>     >     +       KUNIT_CASE(dm_test_ism_cursor_in_full_power_leaves_idle),
>     >             /* dm_ism_dispatch_power_state previous-state arms */
>     >             KUNIT_CASE(dm_test_ism_exit_from_optimized_idle_disallows_idle),
>     >             KUNIT_CASE(dm_test_ism_exit_from_sso_disallows_idle),
>     >     --
>     >     2.56.0
>     >
> 

