Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B36606A32E
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 20:50:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XV7ZOos3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D9CC112693;
	Wed,  9 Dec 2026 20:50:23 +0000 (UTC)
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A72310EC74
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 19:43:59 +0000 (UTC)
Received: by mail-dl1-f52.google.com with SMTP id
 a92af1059eb24-1b5ffcf1681so1232998c88.1
 for <amd-gfx@lists.freedesktop.org>; Wed, 09 Dec 2026 11:43:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796845438; cv=none;
 d=google.com; s=arc-20260327;
 b=Wz+Ly/JWQFC+AXlH6JZy9N7ItJ4sfg5W3l9trjYyU3IYNUw1Idk0KK7YEZl7+exAG/
 auHJlOGxWOov65VkYpncx8tfrXgY0KqozM9byul8Jc9YwV7nv41iCwbsNPTvU2Ifjr2W
 jE2Mc+P1+1368vepu8A9QPy1pDA328XsKqQntzaQFKZD7+8Ejk6APPw3+dTWx30ZFbjC
 0p61kstMcTrN2Oj3aso+TLRjm6GdNzdP+dTAT758B+8tLkAULN3J3lggCQVdByCjQpwZ
 iZz5HiEC06n/yO/stBG2uURYPRR61w4MlPs+VDWFDKD8zJaFpD0YKm/vASr3snvHyvXB
 3ang==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=jDh5koKOXGje4rw5nzVOPv/fHtjoOoJCs208jQCf3vo=;
 fh=hs9oynQb3YjZT40omR8IZyt+l0QN8nu4Bye5abBVWug=;
 b=cPDyujaeeDgWUCo+5jdhxLD1d7HIb/jXBf86O4QFD+3Wym7b1bavWfGvdfvdYPNtCP
 mjuWzTAU7UHNXKK3hbzgZiRnDdKko2PNj1L5soN5HjnQivs5akSMGu9yLHvWHQ7kMDuq
 RHcROSVl0qcuDCKZy3u8/dfc0Gn49uk2hKl8TknAwVV8hkcTt7B3TxnSCbLF7pUk4ATW
 8w0wl3OIkcp1J2EwTGWCqs47Ztl2jHKjGHObvRIJgbhpVBDXHjuns1cVidw1+bst1AF5
 V8j2mMceFwSdAird9DbXGA5VaCtVsPzlxUVPTVnK9Zv8xEhvY2X+GdmycVCaHQrIhK5D
 NepQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796845438; x=1797450238; darn=lists.freedesktop.org;
 h=content-type:to:subject:message-id:date:from:mime-version:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=jDh5koKOXGje4rw5nzVOPv/fHtjoOoJCs208jQCf3vo=;
 b=XV7ZOos3nmLQJYUL+9Q0GzEI69sdYiRq5gC6d+h65tvOr8M6+oPq1n93/fwrrihwYa
 v/9ORXwT6R6r8kPjwhkDkqcm0712kAnxbuLiGxJbMJZ0YUBTDi9J4fat88eZBzySfWAR
 QFwIpTrnlTIVud/fK62p8iZW0X8kbpO4g/IP5i8haGcr9bJq1fYneBnUgK70Wh/AQSld
 87Dnl7Cwg26rZG1N/6zeefo3J/IBL2/cE2bTCjPcdp2Q8wLEyz7i8Gq4L/wF589O0Jtn
 xe3RnaJwn8y7UQ/SjsV6Zq1VVuGlgrWOeN4puin8bQ8R4ZdmAlhD1HJNLv3t16V8Q9mb
 Ja/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796845438; x=1797450238;
 h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jDh5koKOXGje4rw5nzVOPv/fHtjoOoJCs208jQCf3vo=;
 b=hgsJ+/G+m9jBi5IXYmcXEF0SQtOdLOI2jNOtKNoGTCl5IZ0oMPmWcwV6GV7JLMoDR1
 lTBI3oyU6gz/EDOa+kRi/8s7if8qaI8dzI0Mm24IC/Mxjokk7G/Nv3rRaR9tK1QcHAeM
 ISr6a1XrVNpsDZPdk462VK7b5xnMtMxqkzNXBJw2CTZDYfBc9WfHiiAZAdn3B7QFYhwV
 p8WnpsLYbzQi4S1Q7gKe4PvzJSXNqbaFqKFwdh34lfkSzHpL3NUsY2OY7JMWkV5Smlcd
 uv/p1bs+KY0/yUbZsuwX0HIXa7avKig0vyh6RQYKCbD4GTMQck4R/QynNVAECX0nJwPA
 vOkg==
X-Gm-Message-State: APuU4Z/JK7+fpq2BNIbJhvUkBxb2EveokiWkflFnTVUuNjtikiA82sEQ
 AfTtOZtzt9DvP6UPg+aVQ5goIqrje526m7WdCJ/8jPpKcuZcXd6s7PEAfzf/6wZs0xHkWGXL/6l
 wd8wPCGWkWzPZOC405z+71xFoyXnDWkbSB1In
X-Gm-Gg: AZFdTZdFvDN3gBXVMDuYmWycqSpstUuUzDTwtcMASNoI5sr+fFISgJ1GXNy0GIkCS3o
 wNYu+0SSttGSS5B+2Rej7R1rX8U9SUPD8qjPSHmN+s0rpst2CDILkm8MPFln+tTPMLgDkJHGcAP
 wEH2PQDskiV2m+K1J9+pAYDYsLaPS9Z4kxIvFZk6ks+udKhpSWMeJkSHUOGDiRFwxxiD0rvYpYR
 ysTd7OvhTDEIsNTMLwcTxKrqfLKRFGfGL7a0grc/7s5PcNyxaclBTMCpbgYKx3KoK/nME5CzQqt
 rHezNsuLQgQ3B/aXpqYRcOPKZFfE3yC83JvOmRGcMN/+ehuaUQn+B1fR8NHhowZ1Iy0poAAJ7nG
 AIZlzdf24tzalZ8Fuad4Tt4Uo0vTveN8iXfrtsAjM/+/cnj0PJ1UzHXKqQX3bexDNa1LGOTuTQs
 N7kunkMxzErl+X5PVq8EdMY7PW8k/98Iqom0ThYzkoyUsORmf4vw==
X-Received: by 2002:a05:7022:b1d3:10b0:1b5:227:7d1f with SMTP id
 a92af1059eb24-1b5fe81d033mr2888217c88.11.1796845438177; Wed, 09 Dec 2026
 11:43:58 -0800 (PST)
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 9 Dec 2026 11:43:57 -0800
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 9 Dec 2026 14:34:15 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Dylan Steil <steildylanj@gmail.com>
Date: Wed, 9 Dec 2026 11:43:57 -0800
X-Gm-Features: Aa3M54p0Wd5m5Za9-nKOrHSiUHRAJTN5wf6hpSd4WkDlK4gWuU0yyNlbSRGDOKQ
Message-ID: <CAC1vfiC6YgrAum=CAZPx7eGBwrPe2C6jeEbaDv_W6Mib4-5mLg@mail.gmail.com>
Subject: [BUG] drm/amd/display: MST payload accounting leaks after failed link
 training, payloads placed past slot 63, monitors black until reboot
To: amd-gfx@lists.freedesktop.org
Content-Type: multipart/alternative; boundary="0000000000000f16ce066238ae93"
X-Mailman-Approved-At: Wed, 09 Dec 2026 20:50:22 +0000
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000000f16ce066238ae93
Content-Type: text/plain; charset="UTF-8"

Hi,

After a failed DP link training on an MST link, payload_count /
next_start_slot of that connector's drm_dp_mst_topology_mgr stay
permanently too high. Every later modeset on that USB-C port allocates VC
payloads starting at slot 32 instead of 1, so three streams end at slot 94
of a 63-slot MTP. The monitors stay black while the connectors report
connected / enabled / DPMS On / link-status Good with DSC enabled.
Unplug/replug and DPMS off/on do not recover it; the other USB-C port (its
own mgr) works immediately; a reboot clears it.

System
Framework Laptop 13 (AMD Ryzen AI 300), Ryzen AI 9 HX 370 / Radeon 890M,
BIOS 04.02
Kernel 7.3.6 (Arch-based distro build), linux-firmware 20261124, Mesa 26.3.1
Compositor: Hyprland 0.57.2 (atomic KMS)
Dock: Dell Pro Smart Dock SD25, USB-C DP alt mode, 2 lanes HBR3, Synaptics
MST hub (OUI 90-cc-24, sw 9.4)
3x Acer V277U 2560x1440 (two at 75 Hz on DP, one at 70 Hz on the dock's
HDMI port). DSC is needed on all three.

Broken state (amdgpu_mst_topology, connector 2)

payload_mask: 7, max_payloads: 4, start_slot: 1, pbn_div: 29
# port vcpi slots pbn dsc
1 2 1 32 - 52 604 Y
2 3 2 53 - 74 633 Y
3 4 3 75 - 94 578 Y
DPCD payload table: slots 1-31 empty, VCPI 1 in 32-52, VCPI 2 in 53-63,
VCPI 3 absent

After dpms off on all outputs the table is empty (payload_mask 0); on dpms
on the first stream is again allocated at 32 - 69 (pbn 1101, before DSC),
then the state above returns. So with no payloads left, payload_count is
still non-zero and next_start_slot is still 31 too high.

Same dock moved to the other USB-C port (connector 1), same session:

1 2 1 23 - 43 604 Y
2 3 2 01 - 22 633 Y
3 4 3 44 - 63 578 Y

and all three monitors show a picture.

Suspected trigger and leak path

31 slots is one uncompressed 2560x1440@60 stream on this link (pbn 891 /
pbn_div 29). At boot, with the dock attached to that port, link training
failed:

07:38:16.436 [drm] DM_MST: DP14, 2-lane link detected
07:38:17.802 amdgpu 0000:c1:00.0: [drm] *ERROR*
dpcd_set_link_settings:1123: core_link_write_dpcd (DP_DOWNSPREAD_CTRL)
failed
07:38:17.825 amdgpu 0000:c1:00.0: [drm] *ERROR*
dpcd_set_link_settings:1128: core_link_write_dpcd (DP_LANE_COUNT_SET) failed
07:38:17.848 amdgpu 0000:c1:00.0: [drm] *ERROR*
dpcd_set_link_settings:1156: core_link_write_dpcd (DP_LINK_BW_SET) failed
(these three repeat 3 times)
07:38:19.549 amdgpu 0000:c1:00.0: [drm] perform_link_training_with_retries:
Link(2) training attempt 4 of 4 failed @ rate(30) x lane(2) @ spread = 10 :
fail reason:(1)
07:38:19.750 amdgpu 0000:c1:00.0: [drm] enabling link 2 failed: 15
07:38:19.843 amdgpu 0000:c1:00.0: [drm] *ERROR* Failure: unknown encoding
format
07:38:19.869 [drm] DM_MST: stopping TM on aconnector: 00000000815ef8dd [id:
474]
07:38:37.158 amdgpu 0000:c1:00.0: [drm] *ERROR* Failure: pbn_per_slot==0
not allowed. Cannot continue, returning DC_UNSUPPORTED_VALUE.

Reading v7.3.6 (master is identical in these functions):

1. allocate_mst_payload() (dc/link/link_dpms.c) first calls
dm_helpers_dp_mst_write_payload_allocation_table(..., true) ->
drm_dp_add_payload_part1(), which does mgr->payload_count++ and
mgr->next_start_slot += payload->time_slots.
2. It then returns DC_ERROR_UNEXPECTED with "Failure: unknown encoding
format" because cur_link_settings is empty after the failed training (the
07:38:19.843 line).
3. On teardown, deallocate_mst_payload() has the same unknown-encoding
check, returning before
dm_helpers_dp_mst_update_mst_mgr_for_deallocation(), the only caller of
drm_dp_remove_payload_part2(), which is the only place the two counters are
decremented.
4. Nothing else resets them (not set_mst(false), not suspend/resume), only
drm_dp_mst_topology_mgr_init().

I have not instrumented the kernel to confirm step 3 was the path taken,
but the arithmetic matches exactly: a user-space model of the counter logic
with one failed 31-slot enable followed by a normal hotplug gives 32-69 for
the first stream and 32-52 / 53-74 / 75-94 for the final state.

Also, nothing rejects or logs vc_start_slot + time_slots > 63 at commit
time, so the overflow is programmed silently.

Candidate fix (compile-tested only, not yet run on hardware):

--- a/drivers/gpu/drm/amd/display/dc/link/link_dpms.c
+++ b/drivers/gpu/drm/amd/display/dc/link/link_dpms.c
@@ -1360,6 +1360,9 @@ static enum dc_status deallocate_mst_payload(struct
pipe_ctx *pipe_ctx)
if (link_hwss->ext.update_stream_allocation_table == NULL ||
link_dp_get_encoding_format(&link->cur_link_settings) ==
DP_UNKNOWN_ENCODING) {
DC_LOG_DEBUG("Unknown encoding format\n");
+ dm_helpers_dp_mst_update_mst_mgr_for_deallocation(
+ stream->ctx,
+ stream);
return DC_ERROR_UNEXPECTED;
}

Not reproducible on demand yet. I can test patches and capture drm.debug
logs if you tell me which categories are useful.

Thanks

--0000000000000f16ce066238ae93
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Hi,<br><br>After a failed DP link training on=
 an MST link, payload_count / next_start_slot of that connector&#39;s drm_d=
p_mst_topology_mgr stay permanently too high. Every later modeset on that U=
SB-C port allocates VC payloads starting at slot 32 instead of 1, so three =
streams end at slot 94 of a 63-slot MTP. The monitors stay black while the =
connectors report connected / enabled / DPMS On / link-status Good with DSC=
 enabled. Unplug/replug and DPMS off/on do not recover it; the other USB-C =
port (its own mgr) works immediately; a reboot clears it.<br><br>System<br>=
  Framework Laptop 13 (AMD Ryzen AI 300), Ryzen AI 9 HX 370 / Radeon 890M, =
BIOS 04.02<br>  Kernel 7.3.6 (Arch-based distro build), linux-firmware 2026=
1124, Mesa 26.3.1<br>  Compositor: Hyprland 0.57.2 (atomic KMS)<br>  Dock: =
Dell Pro Smart Dock SD25, USB-C DP alt mode, 2 lanes HBR3, Synaptics MST hu=
b (OUI 90-cc-24, sw 9.4)<br>  3x Acer V277U 2560x1440 (two at 75 Hz on DP, =
one at 70 Hz on the dock&#39;s HDMI port). DSC is needed on all three.<br><=
br>Broken state (amdgpu_mst_topology, connector 2)<br><br>  payload_mask: 7=
, max_payloads: 4, start_slot: 1, pbn_div: 29<br>   # port vcpi  slots    p=
bn  dsc<br>   1    2    1  32 - 52   604   Y<br>   2    3    2  53 - 74   6=
33   Y<br>   3    4    3  75 - 94   578   Y<br>  DPCD payload table: slots =
1-31 empty, VCPI 1 in 32-52, VCPI 2 in 53-63, VCPI 3 absent<br><br>After dp=
ms off on all outputs the table is empty (payload_mask 0); on dpms on the f=
irst stream is again allocated at 32 - 69 (pbn 1101, before DSC), then the =
state above returns. So with no payloads left, payload_count is still non-z=
ero and next_start_slot is still 31 too high.<br><br>Same dock moved to the=
 other USB-C port (connector 1), same session:<br><br>   1    2    1  23 - =
43   604   Y<br>   2    3    2  01 - 22   633   Y<br>   3    4    3  44 - 6=
3   578   Y<br><br>and all three monitors show a picture.<br><br>Suspected =
trigger and leak path<br><br>31 slots is one uncompressed 2560x1440@60 stre=
am on this link (pbn 891 / pbn_div 29). At boot, with the dock attached to =
that port, link training failed:<br><br>  07:38:16.436 [drm] DM_MST: DP14, =
2-lane link detected<br>  07:38:17.802 amdgpu 0000:c1:00.0: [drm] *ERROR* d=
pcd_set_link_settings:1123: core_link_write_dpcd (DP_DOWNSPREAD_CTRL) faile=
d<br>  07:38:17.825 amdgpu 0000:c1:00.0: [drm] *ERROR* dpcd_set_link_settin=
gs:1128: core_link_write_dpcd (DP_LANE_COUNT_SET) failed<br>  07:38:17.848 =
amdgpu 0000:c1:00.0: [drm] *ERROR* dpcd_set_link_settings:1156: core_link_w=
rite_dpcd (DP_LINK_BW_SET) failed<br>     (these three repeat 3 times)<br> =
 07:38:19.549 amdgpu 0000:c1:00.0: [drm] perform_link_training_with_retries=
: Link(2) training attempt 4 of 4 failed @ rate(30) x lane(2) @ spread =3D =
10 : fail reason:(1)<br>  07:38:19.750 amdgpu 0000:c1:00.0: [drm] enabling =
link 2 failed: 15<br>  07:38:19.843 amdgpu 0000:c1:00.0: [drm] *ERROR* Fail=
ure: unknown encoding format<br>  07:38:19.869 [drm] DM_MST: stopping TM on=
 aconnector: 00000000815ef8dd [id: 474]<br>  07:38:37.158 amdgpu 0000:c1:00=
.0: [drm] *ERROR* Failure: pbn_per_slot=3D=3D0 not allowed. Cannot continue=
, returning DC_UNSUPPORTED_VALUE.<br><br>Reading v7.3.6 (master is identica=
l in these functions):<br><br>1. allocate_mst_payload() (dc/link/link_dpms.=
c) first calls dm_helpers_dp_mst_write_payload_allocation_table(..., true) =
-&gt; drm_dp_add_payload_part1(), which does mgr-&gt;payload_count++ and mg=
r-&gt;next_start_slot +=3D payload-&gt;time_slots.<br>2. It then returns DC=
_ERROR_UNEXPECTED with &quot;Failure: unknown encoding format&quot; because=
 cur_link_settings is empty after the failed training (the 07:38:19.843 lin=
e).<br>3. On teardown, deallocate_mst_payload() has the same unknown-encodi=
ng check, returning before dm_helpers_dp_mst_update_mst_mgr_for_deallocatio=
n(), the only caller of drm_dp_remove_payload_part2(), which is the only pl=
ace the two counters are decremented.<br>4. Nothing else resets them (not s=
et_mst(false), not suspend/resume), only drm_dp_mst_topology_mgr_init().<br=
><br>I have not instrumented the kernel to confirm step 3 was the path take=
n, but the arithmetic matches exactly: a user-space model of the counter lo=
gic with one failed 31-slot enable followed by a normal hotplug gives 32-69=
 for the first stream and 32-52 / 53-74 / 75-94 for the final state.<br><br=
>Also, nothing rejects or logs vc_start_slot + time_slots &gt; 63 at commit=
 time, so the overflow is programmed silently.<br><br>Candidate fix (compil=
e-tested only, not yet run on hardware):<br><br>--- a/drivers/gpu/drm/amd/d=
isplay/dc/link/link_dpms.c<br>+++ b/drivers/gpu/drm/amd/display/dc/link/lin=
k_dpms.c<br>@@ -1360,6 +1360,9 @@ static enum dc_status deallocate_mst_payl=
oad(struct pipe_ctx *pipe_ctx)<br> 	if (link_hwss-&gt;ext.update_stream_all=
ocation_table =3D=3D NULL ||<br> 			link_dp_get_encoding_format(&amp;link-&=
gt;cur_link_settings) =3D=3D DP_UNKNOWN_ENCODING) {<br> 		DC_LOG_DEBUG(&quo=
t;Unknown encoding format\n&quot;);<br>+		dm_helpers_dp_mst_update_mst_mgr_=
for_deallocation(<br>+				stream-&gt;ctx,<br>+				stream);<br> 		return DC_=
ERROR_UNEXPECTED;<br> 	}<br><br>Not reproducible on demand yet. I can test =
patches and capture drm.debug logs if you tell me which categories are usef=
ul.<br><br>Thanks</div></body></html>

--0000000000000f16ce066238ae93--
