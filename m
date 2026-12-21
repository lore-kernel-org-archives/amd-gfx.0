Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 002546166491
	for <amd-gfx@archiver.kernel.org>; Mon, 21 Dec 2026 17:42:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IIi3TuE/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8AEBC10F915;
	Mon, 21 Dec 2026 17:42:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C410710F90E;
 Mon, 21 Dec 2026 17:42:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 00F1462693;
 Mon, 21 Dec 2026 17:42:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD9FC1F000D9;
 Mon, 21 Dec 2026 17:42:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797874936;
 bh=Bdn09ax0gx6K5RZF0sWtBpPflz8rqLKTsqI53s55SXs=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=IIi3TuE/jteDSmSns6r5E8FQT6YWiIWAP6IMs/ohtO0JHBrpEW45GfGBYwaBnR0VC
 vOHSpx6NpK5xVD+ZlRMRgo6/yPt3DD9OhGEnq+5yVVYIhsoSmvppMMjdLMlan5T4Y5
 pCQnHV8Rt4ltjtip0DGtFahJsyEvDoAjx9xYiOiNSDMSSw9gYhJrbj/LOmw71qQ/hS
 0oJHKVXJL0JoBU9cR81l1IiNJgfSe+81D7wsolesgI8EsfAKUKBTEjfdpvOIndvWsv
 B9QRZTRbhNQVMw+HuFyXIPhZxkQuDYfqeZFauo+T/GZ9Z0fRn4pOXK1o+MWNF2dxYw
 /Go/wUjIszYtw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Matthew Stewart <Matthew.Stewart2@amd.com>,
 Gabe Teeger <gabe.teeger@amd.com>, George Zhang <george.zhang@amd.com>,
 Dan Wheeler <daniel.wheeler@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>, Sasha Levin <sashal@kernel.org>,
 harry.wentland@amd.com, sunpeng.li@amd.com, Rodrigo.Siqueira@amd.com,
 christian.koenig@amd.com, Xinhui.Pan@amd.com, airlied@gmail.com,
 daniel@ffwll.ch, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amd/display: Fix DCN42B plane alpha
Date: Mon, 21 Dec 2026 12:04:22 -0500
Message-ID: <20261221171316.1184659-947-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Matthew Stewart <Matthew.Stewart2@amd.com>

[ Upstream commit 972dc9b7c107648ce5087aea2963e5fce4c39547 ]

Like DCN42, the alpha field is 12 bits compared to the 16 bit value in
plane_state; must convert it.

Reviewed-by: Gabe Teeger <gabe.teeger@amd.com>
Signed-off-by: Matthew Stewart <Matthew.Stewart2@amd.com>
Signed-off-by: George Zhang <george.zhang@amd.com>
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `972dc9b7c1076` to the checked-out v7.3.6 tree.** On DCN42B,
a request for 50% overlay opacity produces `0x080` in a 12-bit field,
about 3.1% of full scale. The patch produces `0x800`, the correct
midpoint. The one-line change applies cleanly, and I verified the
corrected conversion across all 65,536 possible DRM alpha values. [Local
conversion](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c:121) ·
[DCN42B register mask](/home/sasha/linux-
cve/drivers/gpu/drm/amd/include/asic_reg/dcn/dcn_4_2_1_sh_mask.h:19785)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `drm/amd/display`. Action `Fix`. The stated
intent is to correct plane alpha on DCN42B. |
| 1.2 Tags | `Reviewed-by: Gabe Teeger <gabe.teeger@amd.com>` · `Signed-
off-by: Matthew Stewart <Matthew.Stewart2@amd.com>` · `Signed-off-by:
George Zhang <george.zhang@amd.com>` · `Tested-by: Dan Wheeler
<daniel.wheeler@amd.com>` · `Signed-off-by: Alex Deucher
<alexander.deucher@amd.com>`. These are all five trailers. |
| 1.3 Body | The author identifies the width mismatch between the 16-bit
DRM value and the 12-bit hardware field. The message gives no kernel
version, user report, reproducer, or observed screen output. The opacity
error above follows from the local code and register definition. |
| 1.4 Hidden fix | The subject explicitly identifies a fix, and the diff
corrects the value passed to the display hardware. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file,
`drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c`, with one
insertion and zero deletions. The only function changed is
`amdgpu_dm_plane_fill_blending_from_plane_state()`. |
| 2.2 Before and after | In the normal `alpha < 0xffff` path, display IP
`4.2.1` currently reaches `alpha >> 8`. Adding its IP version to the
existing condition selects `alpha >> 4`. Fully opaque input bypasses
this conversion. |
| 2.3 Mechanism | Hardware field-width mismatch. The old conversion can
supply at most `0x0ff` to `MPCC_GLOBAL_ALPHA`, whose DCN42B mask is
`0xfff`. This makes partially transparent overlays more transparent than
requested. |
| 2.4 Quality | The patch reuses the existing 12-bit conversion and adds
one exact IP-version comparison. It introduces no allocation, locking,
lifetime change, or API change. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Origin | `0a5e0416e1915` wired DCN42B into Display Core.
`c2630fdd65d8` enabled its display-manager IP block. Both first appear
in the v7.2 release, where the plane helper still used `>> 8`
unconditionally. The mismatch therefore dates to hardware enablement. |
| 3.2 `Fixes` target | The commit has no `Fixes` trailer. The origin
above was established through blame, commit inspection, and release
ancestry. |
| 3.3 File history | `829769f1cfe88` introduced 12-bit conversion for IP
`4.2.0`. `992694ad28584` extended it to `6.0.0`. Both are ancestors of
local `HEAD`. The later `7744262f5d63f` changed per-pixel format
detection, a separate part of the helper. |
| 3.4 Author | Matthew Stewart authored the DCN42B enablement and other
DCN42B register fixes, including `77c9d06187f18` and `b7d69145907cd`.
The checkout lists Harry Wentland and Leo Li as AMD Display Core
maintainers and signatory Alex Deucher as an AMDGPU maintainer. |
| 3.5 Prerequisites | The hardware support, IP lookup, 12-bit
conversion, and register writer are all present in v7.3.6. The change
stands alone. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` returned server errors,
including on retry. The archived September 16, 2026 submission contains
the same one-line change. The thread shows zero direct replies to patch
42. I found no patch-specific objection, change request, or later
revision. Complete revision history remains unverified. [Original
patch](https://www.mail-archive.com/amd-
gfx%40lists.freedesktop.org/msg151529.html) · [Archived
thread](https://lore-kernel.gnuweeb.org/amd-
gfx/20260916175301.368306-64-george.zhang%40amd.com/T/) |
| 4.2 Review and testing | George Zhang sent the patch to `amd-gfx`,
copying both Display Core maintainers, reviewer Gabe Teeger, and tester
Dan Wheeler. Wheeler reported testing the series on two APU and two
discrete-GPU systems. His report does not identify a DCN42B-specific
alpha test. [Thread headers](https://lore-kernel.gnuweeb.org/amd-
gfx/20260916175301.368306-64-george.zhang%40amd.com/T/) · [Wheeler’s
test report](https://mail-archive.com/amd-
gfx%40lists.freedesktop.org/msg151754.html) |
| 4.3 Bug report | There is no `Reported-by` or `Link` trailer. I found
no separate user report or affected-user count. |
| 4.4 Series | This was patch 42 of 64 in an AMD display batch. Patch 12
reorganized blending tests. Patch 42 uses only implementation already in
the checkout and applies independently. [Series cover
letter](https://www.mail-archive.com/amd-
gfx%40lists.freedesktop.org/msg151503.html) |
| 4.5 Stable discussion | The accessible archives and indexed searches
yielded no stable-specific nomination or objection. Direct stable-list
search was unavailable, so its full history is unverified. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Modified function |
`amdgpu_dm_plane_fill_blending_from_plane_state()` translates DRM
blending state into AMD display-plane settings. |
| 5.2 Callers | `fill_dc_plane_info_and_addr()` is the sole direct
production caller. It runs during plane-state construction and from
`amdgpu_dm_commit_planes()` on plane flips. Five direct KUnit call sites
also exercise the helper. [Production call](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c:3053) |
| 5.3 Callees and consumers | The helper obtains the AMD device with
`drm_to_adev()` and reads its display IP with `amdgpu_ip_version()`.
DCN42B uses `dcn42_update_mpcc()`, which passes the value into the blend
configuration. `mpc42_update_blending()` writes it to `MPCC_CONTROL2`.
[Blend configuration](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/hwss/dcn42/dcn42_hwseq.c:323) ·
[Register write](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/dc/mpc/dcn42/dcn42_mpc.c:55) |
| 5.4 Userspace reachability | AMDGPU exposes the global `alpha`
property on eligible overlay planes. A KMS client can set it through
`DRM_IOCTL_MODE_ATOMIC`. DRM copies it to `state->alpha`, and the AMD
atomic check or commit path reaches the helper. The ioctl requires DRM
modesetting authority. [Overlay property](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c:2217) ·
[Property setter](/home/sasha/linux-
cve/drivers/gpu/drm/drm_atomic_uapi.c:588) |
| 5.5 Similar cases | IP `4.2.0` and `6.0.0` already use `>> 4` in the
same helper. The local DCN4.2 KUnit case expects `0x800` for `0x8000` on
`4.2.0`. It does not exercise `4.2.1`. [Existing
test](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/amdgpu_dm/tests/
amdgpu_dm_plane_test.c:1158) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected checkout | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. The checkout maps display IP `4.2.1` to
`DMUB_ASIC_DCN42B`, defines its 12-bit field, and still selects the
eight-bit fallback. [IP mapping](/home/sasha/linux-
cve/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c:563) |
| 6.2 Application | `git apply --check --verbose` succeeded at line 127
with a −20-line offset. The earlier per-pixel format change accounts for
nearby source differences. No backport edit is needed. |
| 6.3 Equivalent fix | The path-limited history search found the DCN4.2
global-alpha fix and the per-pixel format fix. Direct inspection and
execution of the local helper confirm the DCN42B error persists. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT.** This is the AMD display driver’s
hardware-composition path. The affected operation is specific to DCN42B
overlays. |
| 7.2 Activity | The latest 20 local commits under AMD display include
fixes to bandwidth programming, writeback, display clocks, and connector
detection. The subsystem is actively maintained. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Users of DCN42B with AMD Display Core and DCN
support enabled, using hardware overlays with plane-wide opacity. DCN42B
advertises the required universal-plane and alpha capabilities. [Plane
capabilities](/home/sasha/linux-cve/drivers/gpu/drm/amd/display/dc/resou
rce/dcn42b/dcn42b_resource.c:767) |
| 8.2 Trigger | An authorized KMS client sets a non-opaque overlay alpha
for which the two conversions differ. The result is deterministic. A
render-only client cannot issue this modesetting ioctl. Frequency in
deployed systems is unknown. |
| 8.3 Severity | **MEDIUM**, visible display correctness. With global
alpha alone, half opacity yields 128 out of 4,095 before the fix and
2,048 out of 4,095 afterward. |
| 8.4 Trade-off | **High benefit for affected users, very low regression
risk.** In an isolated test of the actual helper, the patch corrected
65,519 input values on `4.2.1`. All 65,536 outputs were identical before
and after on each of the three comparison IPs tested. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence balance | **For** — supported hardware, reachable user-
visible error, matching register definition, independent review, series
testing, exhaustive conversion check, and clean application. **Against
or unresolved** — the affected population is hardware-specific, field
incidence is unknown, and DCN42B-specific physical display testing is
unverified. |
| 9.2 Stable rules | **1. Correct and tested — PASS.** The register
mask, helper test, and series test report support the change. **2. Real
user-facing bug — PASS.** The driver programs the wrong overlay opacity.
**3. Important issue — PASS.** The magnitude of the visible blending
error qualifies under the local rules for hardware correctness fixes.
**4. Small and contained — PASS.** One line, one function, one file.
**5. No feature or API addition — PASS.** It corrects an existing
property. **6. Applies locally — PASS.** The upstream diff passed the
dry run. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9) |
| 9.3 Exception category | Hardware-specific programming correction for
an already-supported display engine. It also qualifies under the
ordinary real-bug criterion. |
| 9.4 Decision | Backport the upstream one-line change to this checkout.
|

### Verification

- **Phase 1.** Checked the repository root, `HEAD`, Makefile version,
  and project-memory location. The matching project directory had no
  memory index. The path-limited subject search found the candidate on
  `origin/master`; `git show` confirmed the subject, body, author, and
  trailers.
- **Phase 2.** Inspected the complete commit inventory, unified diff,
  and local function. Confirmed `+1/−0`, the `alpha < 0xffff` guard, and
  both shifts.
- **Phase 3.** Used line-limited blame on the conversion and hardware
  dispatch, path-limited file and author histories, `git show`, and
  release ancestry checks. Confirmed DCN42B enablement and the original
  eight-bit conversion in v7.2. The historical DMUB mapping was in
  `amdgpu_dm.c` before extraction to its current filename.
- **Phase 4.** Ran `b4 dig -c`, `-a`, and `-w`. All returned archive
  errors. Direct lore queries also failed. Checked the matching patch,
  recipients, reply count, cover letter, and tester’s reply through
  archive mirrors, then searched for later revisions and stable
  discussion. [Patch thread](https://lore-kernel.gnuweeb.org/amd-
  gfx/20260916175301.368306-64-george.zhang%40amd.com/T/) · [Test
  report](https://mail-archive.com/amd-
  gfx%40lists.freedesktop.org/msg151754.html)
- **Phase 5.** Semcode was unavailable. Used `git grep`, `rg`, and
  source inspection to trace the overlay property, atomic ioctl
  permission check, production and test callers, IP lookup, DCN42B
  hardware-sequencer inheritance, MPC construction, register write, and
  all four MPCC alpha masks.
- **Phase 6.** Checked the target file against `HEAD`, inspected related
  alpha commits, and ran `git apply --check --verbose`. Confirmed the
  working file matched `HEAD` and the candidate applied cleanly.
- **Phase 7.** Read the AMD Display Core and AMDGPU `MAINTAINERS`
  entries, the display Kconfig and resource Makefile, and the latest 20
  path-limited subsystem commits.
- **Phase 8.** Applied the patch to a temporary copy and compiled the
  original and patched local helpers with stub device objects. Tested
  every 16-bit input on IPs `4.2.1`, `4.2.0`, `6.0.0`, and `3.1.4`. All
  comparisons passed. This was a helper-level test. I did not run a
  kernel build, KUnit suite, or physical display test.
- **Phase 9.** Checked the local stable rules and mainline ancestry. A
  final batch of read-only checks initially hit a sandbox temporary-
  space error and completed on retry. The verdict relies on the local
  code, register semantics, and verified clean application.

**YES**

 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c
index a2b8f70336160..1d80b3a78690f 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c
@@ -127,6 +127,7 @@ void amdgpu_dm_plane_fill_blending_from_plane_state(const struct drm_plane_state
 		 * 16-bit, so scale it down to the width the hardware expects.
 		 */
 		if (amdgpu_ip_version(adev, DCE_HWIP, 0) == IP_VERSION(4, 2, 0)
+		    || amdgpu_ip_version(adev, DCE_HWIP, 0) == IP_VERSION(4, 2, 1)
 		    || amdgpu_ip_version(adev, DCE_HWIP, 0) == IP_VERSION(6, 0, 0))
 			*global_alpha_value = plane_state->alpha >> 4;
 		else
-- 
2.53.0

