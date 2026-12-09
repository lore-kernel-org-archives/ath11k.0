Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C366B606A335
	for <ath11k@archiver.kernel.org>; Wed,  9 Dec 2026 01:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YLtYwT+V;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GV5KYqQ8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5ODhlsrpd+xOiYFo2nTOrG9TGtGcN6fVwaZMQ9BLFCQ=; b=YLtYwT+Vnt1YUftb/LkTvSEm7F
	zcewEWKMWf1cp3SY5FcgpjNMCp4yKbJp4zooUNzfJLn06xt/A+eadPfN6+xpUycXMIrg886ukXaHj
	ErknZ6Y6z/8dVQPMzpWly78EKK/ay1C121iOAnQJNJcupaaIwW4QmnjLAFbqT1nOnRfOLZgHJfJ6I
	imt5xnyE3GXwKc3ACWuRSkHz6sB9dyXK52yuKQ7PITP78neKYrUI/wOqb7brBYjlwZLGw09N6Cctv
	WrZ/iSh1Du5rgRRE1uX5Zhjmo3omzRu7v65ilDJkSsb82KEhYXQ5yobHiRzpA62GLoW6kxpJ2gyYP
	9IUDxssw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb6HJ-0000000AfHR-2JN7;
	Wed, 09 Dec 2026 01:15:29 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb6HH-0000000AfHI-39Je
	for ath11k@lists.infradead.org;
	Wed, 09 Dec 2026 01:15:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 936A1611C9;
	Wed,  9 Dec 2026 01:15:26 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796778926;
	b=Fb/VC1SSq1qImSNb+zNceyQhY5t9+ODfMRqKWNURs1ietnvRCG24Rl6BAacu+PMvPxuv
	 7BVNI2ZbJRRhPVFZDvppaPdJOdx9wDUBj+gyR+L4PiPKv+F9ATIbMitBO0dfz35j3N6JN
	 RvNvU82aeiWS/leglcXQhCaq89KQG8qeE2XUQGPTxkgcEBgwyH5xalFd0lVE2dBvXKQcw
	 2eNoLMhkGIgntCduTvZyNOfDN98n89J5ZYMNGmHam1RElFZctYyYFmJaBbrNVTqL0fo0Y
	 S+l3m56yEvJ7R7f4Nev/HnatGFiGGkqSWK5vA0dsoV55aFj30r8lT+xqsHwPOehdOlg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796778926;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5ODhlsrpd+xOiYFo2nTOrG9TGtGcN6fVwaZMQ9BLFCQ=;
	b=jTabQeH2WpLM228YSa8NrrYLHFcqmkIMz3V5ue9CHMGRV3VFdrMehVHp1gxgalKxW76G
	 htMRqI2n4ZRZsHXz0+iBtx0lCOJUht8b/u1l/JwnTADLgAyDbr5y8+YIVbPZZvfsUpGzD
	 rQSCtx3goMjGwyCOHCnvkSl/un8mLGfHJM78N9Aj99wdHiXoxPrcJVZD6VWSgXgAYu/A1
	 FYMUZYNYFRq5h+scVATQgGJ65aukLc61MyIBBGkmNauZU07SdjxfGcXQJCUP6gSM5v2RK
	 e1cIkH2lzrPK+EntLYvuBA0oDur972INU57WCv2EAdCF7tp2qlNDGl1dAW9FNjRaegQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 825651F00936;
	Wed,  9 Dec 2026 01:15:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778926;
	bh=5ODhlsrpd+xOiYFo2nTOrG9TGtGcN6fVwaZMQ9BLFCQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=GV5KYqQ878MghHLey7iDRC6CoHap/s6VliwFAwsRnj5UsXoUSF12myXAUt4D/TMNm
	 1ACCM1JtnQqo/7QP1TjUqP8j1XFU+87SdXWw6BycjRqdI31rhlGftmKfdy8iAYSl21
	 cSPS4NUiMEI38ZIjDUklBOkEz1GnN4oTqUFrNhHJy+dal2FqQztBqalzo8IpTrPDvo
	 e+LHfiuwJZ4iZ5Qborw2uJIlOEA5w6BzDuLYIyeBueuoC2phIma2I48q8BQoeMssep
	 QkI24kPBXdnivXb1JuBljrddum7SEsSsrJJDNPVCMW6mtvq+kmAV0Kiqv/pwfiaGpv
	 pVCwSCQpw2V0Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D869D51662;
	Wed,  9 Dec 2026 01:15:24 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 19:15:24 -0600
Subject: [PATCH ath-next] wifi: ath11k: set the country again after a
 firmware recovery
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-b4-ath11k-recovery-country-v1-1-3b7971706f24@gmail.com>
X-B4-Tracking: v=1; b=H4sIAKurGGsC/yWMQQqDMBBFryKz7kCSWpFepXSRxLGOhaRMoljEu
 xt19Xl83lshkTAleFYrCM2cOIYC+laBH2z4EHJXGIwyjTaqRVejzYPWXxTycSb5o49TyMeapq+
 de1h1V1ACP6GelzP+giJhoCXD+3rS5Eby+WjDtu0lpbZFiAAAAA==
X-Change-ID: 20261208-b4-ath11k-recovery-country-c26f4bb5a030
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>, 
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>, 
 Julius Bairaktaris <julius@bairaktaris.de>, linux-wireless@vger.kernel.org, 
 ath11k@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796778924; l=6698;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=hRR5sw59+pOwo3PYrquKa/8SReb2Ji+CIxsEnmfrpj4=;
 b=12qyx8gDwY5IELsn7sbWG7A6hltCWL54HnAAxPKcgLQx25Z3ADKqdWGs/ouREVGNiFb1sxeol
 t4zwwehnF5DAvfnS3gYfTaBYD9/J7npftJ3aUeoJwxhb9fFxNp8YPNM
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: ath11k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath11k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath11k/>
List-Post: <mailto:ath11k@lists.infradead.org>
List-Help: <mailto:ath11k-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/ath11k>,
 <mailto:ath11k-request@lists.infradead.org?subject=subscribe>
Reply-To: christophergriffin05@gmail.com
Sender: "ath11k" <ath11k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christopher Griffin <christophergriffin05@gmail.com>

After a firmware crash the firmware starts in its default country. For
devices with current_cc_support the country that was set before the
crash is kept in ar->alpha2, and ath11k_mac_op_reconfig_complete() sets
it again, since commit b2beae327e03 ("ath11k: store and send country
code to firmware after recovery"). The other devices, the IPQ8074,
IPQ6018, IPQ5018 and QCN9074 access point chips, set a country with
WMI_INIT_COUNTRY_CMDID and keep nothing, so after a recovery their
firmware runs with the default country.

User space does not see it. Since commit 69a0fcf8a9f2 ("ath11k: Avoid
reg rules update during firmware recovery") the regulatory events of a
recovery are dropped, so the wiphy keeps the regd of the country that
was set, and a second request for that country ends at "Country is
already set" in ath11k_reg_notifier() and sends nothing.

Keep the country for both commands, and send it again in
ath11k_mac_op_reconfig_complete() with the command that set it.

Seen on an AP with an IPQ8074 whose firmware starts in US and was set
to DE, with a debug print of the country in each regulatory event.
After a forced firmware crash the firmware reports US and the FCC DFS
region for both of its pdevs and nothing follows, while "iw reg get"
shows DE for both phys. With the change the firmware reports US and
then, when mac80211 has restarted the radio, DE and the ETSI DFS
region for each pdev, and "iw event" shows each phy set to DE by a
driver request.

The current_cc_support path is not changed.

The change and this message were written with Claude, an AI coding
assistant.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
Found by reading the code after the same gap showed up in ath12k, then
checked on an access point with an IPQ8074 (2.4 GHz and 5 GHz) running
OpenWrt with Linux 6.18 and ath11k from backports 7.2, where the same
change runs. On ath-next it is compile-tested only (x86_64, W=1).

Tests there, APs up on both bands, the firmware crashed with
"echo assert > simulate_fw_crash", and one ath11k_info() line added to
ath11k_reg_handle_chan_list() that prints the pdev, the country, the
DFS region and the recovery flag of each regulatory event:

- unchanged driver, country CA and, in a second run, DE: after the
  crash one event per pdev with US, DFS region 1, flagged as recovery
  and dropped. No further event. "iw reg get" still shows the country
  that was set for both phys, and both APs are back.
- with the patch, country DE, two crashes in a row: the same two US
  events, then 0.4 s to 0.6 s later one event per pdev with DE, DFS
  region 2, not flagged. "iw event" shows "set to DE by a driver
  request" once for each phy. Both APs are back and a station joins
  again.

The Tested-on line is the IPQ8074. QCN9074, IPQ6018 and IPQ5018 take
the same path in the driver.

One thing about the test setup. On this AP a forced crash did not
always recover while the daemons on it poll the radios (survey and
station statistics requests are refused all through the restart). Of
5 such runs 3 ended in a kernel oops: two after the restarted firmware
had crashed a second time and the recovery had failed on the WMI ready
timeout (one trace: ath11k_core_restart() -> ath11k_dp_pdev_free() ->
ath11k_dp_rx_pdev_free()), one 90 ms after the firmware was up again.
That last one was the unchanged driver, and in the first two the
recovery never reached reconfig_complete, so it is not this patch. It
looks like what Julius Bairaktaris's series "wifi: ath11k: firmware
crash recovery fixes" [1] takes care of. The runs with the patch
listed above were done with the polling processes stopped for the
time of the recovery. I plan to test that series on this board.

Not touched:

- A crash while no interface is up. mac80211 does not call
  reconfig_complete then, and the firmware stays in its default country
  until the country is set again.
- Between the restart of the interfaces and the regulatory event of the
  country sent again, the firmware runs with its default country.
  Sending the country before mac80211 restarts the interfaces would
  close that window; this patch keeps the place that b2beae327e03
  chose.
- The current_cc_support path: no such device here.

ath12k has the same gap in its init-country path; a patch for it goes
out separately.

[1] https://lore.kernel.org/r/20261121230731.1206043-1-julius@bairaktaris.de
---
 drivers/net/wireless/ath/ath11k/mac.c | 14 +++++++++++---
 drivers/net/wireless/ath/ath11k/reg.c |  4 +++-
 2 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 04acd526a3ab9..3275e132fa6ec 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -9276,9 +9276,17 @@ ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 		ar->state = ATH11K_STATE_ON;
 		ieee80211_wake_queues(ar->hw);
 
-		if (ar->ab->hw_params.current_cc_support &&
-		    ar->alpha2[0] != 0 && ar->alpha2[1] != 0)
-			ath11k_reg_set_cc(ar);
+		if (ar->alpha2[0] != 0 && ar->alpha2[1] != 0) {
+			if (ar->ab->hw_params.current_cc_support) {
+				ath11k_reg_set_cc(ar);
+			} else {
+				struct wmi_init_country_params param = {};
+
+				param.flags = ALPHA_IS_SET;
+				memcpy(&param.cc_info.alpha2, ar->alpha2, 2);
+				ath11k_wmi_send_init_country_cmd(ar, param);
+			}
+		}
 
 		if (ab->is_reset) {
 			recovery_count = atomic_inc_return(&ab->recovery_count);
diff --git a/drivers/net/wireless/ath/ath11k/reg.c b/drivers/net/wireless/ath/ath11k/reg.c
index 1030e119fd903..125b5cbcf74a3 100644
--- a/drivers/net/wireless/ath/ath11k/reg.c
+++ b/drivers/net/wireless/ath/ath11k/reg.c
@@ -92,12 +92,14 @@ ath11k_reg_notifier(struct wiphy *wiphy, struct regulatory_request *request)
 		return;
 	}
 
+	/* Kept to send it again after a firmware recovery */
+	memcpy(&ar->alpha2, request->alpha2, 2);
+
 	/* Set the country code to the firmware and will receive
 	 * the WMI_REG_CHAN_LIST_CC EVENT for updating the
 	 * reg info
 	 */
 	if (ar->ab->hw_params.current_cc_support) {
-		memcpy(&ar->alpha2, request->alpha2, 2);
 		ret = ath11k_reg_set_cc(ar);
 		if (ret)
 			ath11k_warn(ar->ab,

---
base-commit: 3a63af4482e09a10b0084e6b0d974f3767247e61
change-id: 20261208-b4-ath11k-recovery-country-c26f4bb5a030

Best regards,
--  
Christopher Griffin <christophergriffin05@gmail.com>



