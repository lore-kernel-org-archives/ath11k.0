Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6A6C606A32D
	for <ath11k@archiver.kernel.org>; Sat, 19 Dec 2026 06:01:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XYEJcrvk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=ELT8DCMl;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=tmE4/lnt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=W8YtmrF9ESmjDGTxLRH2XJZmGDBhbeYk6OYNCDmvxo0=; b=XYEJcrvkjO2iU1
	Z48BlRnOVEfwEuOmdfpt749lU9QmLWcTXyFNFsNXNJyoLjUGEuYSU3MwII4WNtpvarHtoD643tdd0
	3Ckvis2BOkEIpAxYoxHmvsakSGvoT44OBJhorJTN+4eJ8Ka98obNEuLqGotwG2K7n8CZMQkIF8RoT
	wz3XNbT1IZ34JCfy/WJPgnvuCMcJE/bALrOFEPv1RpxVAlIhFdZRAZW1kVAYNegXLpbgXP0gr9NgN
	3s8OBP1KbsqEaEl86QN7Z4BA6qTTMG8rdINMeoECs1e2jXAxcOkleoGlcvzSJyYEJvOfSDxRriJSc
	NEgU+E5CO4mfAkuiAHlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenVl-000000049X6-1LlP;
	Sat, 19 Dec 2026 06:01:42 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenUZ-000000048Zn-3ZrY
	for ath11k@bombadil.infradead.org;
	Sat, 19 Dec 2026 06:00:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=W8YtmrF9ESmjDGTxLRH2XJZmGDBhbeYk6OYNCDmvxo0=; b=ELT8DCMlES2IVQ92KV/p3Pghlp
	Kj0Z+ck0Quso8gu7KKxXHv9nb7poIk0koFSHht9f9a9ef2CEcbzRxzFKjE+4HqYxLmzVs0NR1GrsQ
	RKejfZgSg1mgTR8DKZYL7uvLTEEUAgoorK+YYwj3ZpeblPiJmB0p26UXy6LfLdcx9bJaRtFzIi7Qr
	2/tVW8w0xoL9wJa8Cqt7yMJvQ4rf38/EZcxv0RFSKuRpgPAIoxCfo+NNx2odFhuC5MJAA3LpQnUUh
	hAHe7u5TeDK1lZG5zACmiBdKl2i9WTp4EYfR/CN2X2KXL+PCFzzXBDVJzVWtkpWh97ZEQkK1gYjpN
	sInRD+7Q==;
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenUW-00000009GQN-3Hf5
	for ath11k@lists.infradead.org;
	Sat, 19 Dec 2026 06:00:26 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso466176066b.3
        for <ath11k@lists.infradead.org>; Fri, 18 Dec 2026 22:00:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660023; x=1798264823; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W8YtmrF9ESmjDGTxLRH2XJZmGDBhbeYk6OYNCDmvxo0=;
        b=tmE4/lntIuon6aYVAe8k0xD1e10ov/Bn7ha+vTa0zkzcmsXLlpoDhADT+SKqkdo1nT
         g9jR+f4+e/Q6ar9Xg41pQl3CdWA6EqKJqCepYl5BPggoYqhBRDdNyKF9sQItcMlj4Ubc
         E5MXgKjKhr3kb1F4c1vt6CKXpXIzIxpV0hT73VdSF8bCA/jh8ZRFaGROxsNJZxz2TJiK
         DhXaSi/n5bw4tKEX2xX6tFeWDRwmsRbpPDgdolZKiDWGsKoi+FPH5YHAyYj/TP2lZ2DM
         WDQWwOwumw/dQuLYP9UTULgk9u6UaqISG3IjQ6dHtFkxLlxb2WcQAnWKv/O8Yty8rZza
         ldhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660023; x=1798264823;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W8YtmrF9ESmjDGTxLRH2XJZmGDBhbeYk6OYNCDmvxo0=;
        b=Zu4rOpK3YB1OoxYzUoBtg9JIPwOffNE/UlWWykUCnmQSMS0z+1JuqroP/vFGs0WJ3G
         Cq/2JDiyALyy7TyJKTeNMusBbjMrRtV58EKH8efbpw4FFXwpED5wT4q4mqMiFoF5SRVZ
         Yz/UOXD2ltaG7mrcFavdB0UyXnLdijuyCE2EuyV8je1BpimhTsYWKtdhmhDKMebW5+hu
         UD/YoQtiR2CHjOO2/hoMn+WMdiBnAYba+UI9lY3h24f2Nri34xakIxniTuDGomfz1UdU
         Ezxq2gtutg0f96S8mXSGlv/CbyIObGinVRsyH5/LZhbhl/vo7Mwv3EI7w9Whu9iOgG6H
         30oQ==
X-Gm-Message-State: AB4q+uFIk02w6woLp4vJJEy6RGfEUXKI0iDd80FbGweuZZ5P4BPbj9CI
	vCKL6IYw6n1mKq9yiRehVQVVDH1r+1s2DokZLBQfMUPPlVkI3yVQWXDVuVB4vjZubA==
X-Gm-Gg: AZFdTZf7N+DhxrA4FW/te6dxUK5Hy7OO2yifXJNXE/RgxfzyXbPhvyZXoyNVOCsnF3A
	CMFbZBAo8A8tTSnYgCjXNOCNLUzHVSayKZ1iEv4KTGckL5bPl6EGMJG5+mVreqdkQQayPYwVZdH
	EhZyuTgDSRRfOC7bTpSHpxZmfexjqWL6oS1d+vkWN0F5wP3uzlikP4dKlBzxnfhkgcLbG5fX9h5
	dgPm4Es58UKYlpBQDaZMC6efBZ+dyoh8dzpuXRk3J4UEZX3mc6iysotJsgj+Y+G3MDYQ6ZbWGDV
	CX2zJP4LZHTuRm+TI/Da9Qw0kV48LOJjqIouE09Bp/1DsS5vHZ5Nqjifvw9zMUuBwTu0mnXOeZ+
	2sijoLKGS2fUzfqtkBI7dnvkEl5EBA4DCqigttl2067OrhLYfy4FZLH3FZ1tNtJaY8LPAIswjGZ
	E2agYkvUh3Yqo6lGXe5HnaYy0iE98mDURTEKglKuqVmxQrAfcbA8mOnBnHulo7lNkCUrwmUPvhz
	+ML9V2QtC1+XQC5ZQeUcysCTXmV05lrtv6InjHVh5Ffik3poplT/BpMn3WytA+9lqXmwQqWE27r
	QWn5Af/MBkwCpjuOrJnMYtapBrm3zldw9PVEMLrXcz9+Sy/FS1NbSIkKRAsMcoTB6aOOdrBbnfw
	7Mku0+1stoC8nJXlbTl1fJtrIKvuDCmdxyLrohIldwCER6I5A2EU1bR036GYzXx5gTEInsHQokd
	VT7tAQ35yqta+wOquQMwRZE6gsovakW9DAGcFj5zuVuCh2sVHaP14BiSMGqekIBmA7po8GNt20E
	fpZFdBCNtN31IMcgn9nQc6sImmeks0lpI1gKs+h3jZ059Yz5z1/+bUcRddUlt3S4z7Mu9z0uI1M
	S1HtuCrkWlcn0EnILHk6Qjfn7MTEA4vCjg==
X-Received: by 2002:a17:906:c14f:b0:c46:d493:501a with SMTP id a640c23a62f3a-c599c67a6b5mr29943766b.22.1797660022554;
        Fri, 18 Dec 2026 22:00:22 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:21 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	lkp@intel.com,
	Harshitha Prem <harshitha.prem@oss.qualcomm.com>,
	Harsh Kumar Bijlani <harsh.bijlani@oss.qualcomm.com>,
	Ripan Deuri <quic_rdeuri@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>
Subject: [PATCH ath-next v2 11/15] wifi: ath11k: do not skip the reset for a crash during a restart
Date: Sat, 19 Dec 2026 06:59:52 +0100
Message-ID: <20261219055956.3803827-12-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_060025_028263_0E881290 
X-CRM114-Status: GOOD (  30.57  )
X-Spam-Score: -0.2 (/)
X-BeenThere: ath11k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath11k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath11k/>
List-Post: <mailto:ath11k@lists.infradead.org>
List-Help: <mailto:ath11k-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/ath11k>,
 <mailto:ath11k-request@lists.infradead.org?subject=subscribe>
Sender: "ath11k" <ath11k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On PCI devices ath11k recovers from a firmware crash in
ath11k_core_reset(), queued by the MHI RDDM callback: it halts the
radios, power cycles the device and, once the firmware is back,
ath11k_core_restart() lets the mac80211 restart of the radios go on.
The reset ends in ath11k_mac_op_reconfig_complete(), which marks the
radio on, reports it recovered and, after the last radio, calls
ath11k_core_reset_done().

If the firmware crashes again while mac80211 reconfigures a radio, the
new reset finds reset_count above one and waits up to 20 s for
reset_complete, as for a second report of the crash already being
handled. Nothing tells the running reconfiguration: the RDDM callback
does not set ATH11K_FLAG_CRASH_FLUSH, and the QMI SERVER_EXIT handler
leaves the radios alone while is_reset is set. The reconfiguration goes
on against the crashed firmware and ends in reconfig_complete(), which
reports the radio recovered and ends the reset. The new reset then
skips itself: the firmware stays crashed and nothing recovers it.

A crash reported after the firmware of the previous reset is back is a
new crash. Handle it as ath12k does:

- The RDDM callback sets ATH11K_FLAG_CRASH_FLUSH before it queues the
  reset, so WMI calls fail at once and a restart can tell that the
  firmware is gone. ath11k_core_reconfigure_on_crash() clears it when
  the firmware is back, as before. Before the flag, it requests another
  mac80211 restart for a radio still being restarted, as the SERVER_EXIT
  handler does since "wifi: ath11k: restart a radio whose firmware
  crashes during its restart", so that the calls that fail on the flag
  find that restart pending.
- A reset that finds ATH11K_FLAG_RESET_FW_READY set, so the firmware of
  the previous reset is back while not all of its radios have reported,
  ends that reset in its place: clearing the flag keeps its radios from
  ending it. It counts as a failed recovery so that the limits on
  consecutive failures still apply, and the new reset runs as soon as
  the restart work that set the flag has finished.
- A reset requests that restart as well, also for a reset through
  debugfs, so that ath11k_core_post_reconfigure_recovery() does not
  mark the radio wedged.
- ath11k_mac_op_start() waits for a reset as for the recovery after
  SERVER_EXIT: until the reset has set up the radios, then for its
  firmware, both outside conf_mutex, which the reset takes to count the
  radio. A restart requested by the reset would otherwise reach the
  firmware before the reset set it up, or hold conf_mutex while the
  reset waits for it. reconfigure_complete is reinitialised before the
  reset requests a restart.
- A restart during which the firmware crashed and that no other restart
  supersedes leaves its radio on with its queues stopped, as for a
  radio that runs when the firmware crashes, without reporting it
  recovered or ending the reset; the recovery of the crash restarts it
  and wakes them.
- On AHB nothing queues a reset for a crash. The QMI SERVER_EXIT
  handler ends a reset whose firmware is back in the same way, and then
  handles the crash as one outside a reset: it requests the restart
  that supersedes the running one, and the restart work restarts the
  radios that are on. It skipped both while is_reset was set, and the
  restart work took the path of the reset, so that a radio whose restart
  the crash cut short stayed on with its queues stopped.
- A reset that waited skips itself only if the firmware has not crashed
  again since the previous reset brought it back.

Fixes: 13da397f884d ("ath11k: add support for device recovery for QCA6390/WCN6855")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: request the restart before CRASH_FLUSH, wait outside conf_mutex,
    no queue wake on CRASH_FLUSH (Sashiko); SERVER_EXIT ends a reset
    whose firmware is back, for AHB; rewrapped to 80 columns.

 drivers/net/wireless/ath/ath11k/core.c | 57 +++++++++++++++++++++++---
 drivers/net/wireless/ath/ath11k/core.h |  1 +
 drivers/net/wireless/ath/ath11k/mac.c  | 29 ++++++++++---
 drivers/net/wireless/ath/ath11k/mhi.c  |  9 +++-
 drivers/net/wireless/ath/ath11k/qmi.c  |  6 +++
 5 files changed, 90 insertions(+), 12 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 63bb684b9b4d8..b7f1b85f75fa8 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2467,6 +2467,7 @@ void ath11k_core_restart_reconfiguring(struct ath11k_base *ab)
 				   i);
 	}
 }
+EXPORT_SYMBOL(ath11k_core_restart_reconfiguring);
 
 /**
  * ath11k_core_recovery_start() - note that the firmware is back for a recovery
@@ -2753,6 +2754,26 @@ static void ath11k_core_reset_fail(struct ath11k_base *ab)
 	ath11k_core_reset_done(ab, false);
 }
 
+/**
+ * ath11k_core_reset_fw_down() - end a reset whose firmware went down
+ * @ab: device
+ *
+ * Called when the firmware goes down. If it is the firmware that the reset
+ * in progress brought back, while mac80211 restarts the radios, the reset
+ * failed: end it, so that the crash is recovered as one outside a reset.
+ * The reset powers down the firmware that it replaces before that firmware
+ * is back, so its own power cycle does not end it.
+ */
+void ath11k_core_reset_fw_down(struct ath11k_base *ab)
+{
+	spin_lock_bh(&ab->base_lock);
+	if (test_and_clear_bit(ATH11K_FLAG_RESET_FW_READY, &ab->dev_flags)) {
+		ath11k_err(ab, "firmware crashed again during recovery\n");
+		ath11k_core_reset_fail(ab);
+	}
+	spin_unlock_bh(&ab->base_lock);
+}
+
 /**
  * ath11k_core_reset_radio_done() - report a radio to the reset that counted it
  * @ar: radio
@@ -2884,7 +2905,21 @@ static void ath11k_core_reset(struct work_struct *work)
 	reset_count = atomic_inc_return(&ab->reset_count);
 	spin_unlock_bh(&ab->base_lock);
 
-	if (reset_count > 1) {
+	if (reset_count > 1 &&
+	    test_and_clear_bit(ATH11K_FLAG_RESET_FW_READY, &ab->dev_flags)) {
+		/*
+		 * The firmware that the previous reset brought back crashed,
+		 * or a reset was requested through debugfs, while mac80211
+		 * restarted the radios. That reset is over and failed; this
+		 * one ends it below and replaces it once the restart work that
+		 * brought the firmware back has finished. Clearing the flag
+		 * keeps its radios from ending it first.
+		 */
+		if (test_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags))
+			ath11k_err(ab, "firmware crashed again during recovery\n");
+		else
+			ath11k_info(ab, "reset requested during recovery\n");
+	} else if (reset_count > 1) {
 		/* Sometimes it happened another reset worker before the previous one
 		 * completed, then the second reset worker will destroy the previous one,
 		 * thus below is to avoid that.
@@ -2894,8 +2929,13 @@ static void ath11k_core_reset(struct work_struct *work)
 		time_left = wait_for_completion_timeout(&ab->reset_complete,
 							ATH11K_RESET_TIMEOUT_HZ);
 
-		/* the previous reset ended and brought the firmware back */
-		if (time_left && !atomic_read(&ab->fail_cont_count)) {
+		/*
+		 * The previous reset ended and brought the firmware back. It
+		 * covered this crash unless that firmware has crashed again
+		 * since.
+		 */
+		if (time_left && !atomic_read(&ab->fail_cont_count) &&
+		    !test_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags)) {
 			ath11k_dbg(ab, ATH11K_DBG_BOOT, "to skip reset\n");
 			atomic_dec(&ab->reset_count);
 			return;
@@ -2922,15 +2962,22 @@ static void ath11k_core_reset(struct work_struct *work)
 	ab->is_reset = true;
 	atomic_set(&ab->reset_radios, 0);
 	reinit_completion(&ab->recovery_start);
+	/* before a restart requested below can wait for it */
+	reinit_completion(&ab->reconfigure_complete);
 
 	ath11k_coredump_collect(ab);
+	/* a radio that mac80211 is still restarting is restarted again */
+	ath11k_core_restart_reconfiguring(ab);
 	ath11k_core_pre_reconfigure_recovery(ab);
 
-	reinit_completion(&ab->reconfigure_complete);
-	/* the radios do not wait for the firmware in a reset */
+	/*
+	 * The radios wait for the firmware on reconfigure_complete in a
+	 * reset; the recovery ended below lets them go on to that wait.
+	 */
 	down = ath11k_core_recovery_start(ab);
 	radios = ath11k_core_post_reconfigure_recovery(ab, true);
 
+	/* once each radio is counted and its conf_mutex is free again */
 	ath11k_core_recovery_end(ab, down, true);
 
 	if (radios) {
diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 63f52f1ab3180..7975a6f3e889a 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -1318,6 +1318,7 @@ int ath11k_core_check_dt(struct ath11k_base *ath11k);
 int ath11k_core_check_smbios(struct ath11k_base *ab);
 void ath11k_core_halt(struct ath11k *ar);
 void ath11k_core_restart_reconfiguring(struct ath11k_base *ab);
+void ath11k_core_reset_fw_down(struct ath11k_base *ab);
 u32 ath11k_core_recovery_start(struct ath11k_base *ab);
 u32 ath11k_core_fw_down_count(struct ath11k_base *ab);
 bool ath11k_core_fw_recovered(struct ath11k_base *ab, u32 *down, bool *back);
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 371f16510b533..22720f10a5907 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6625,7 +6625,10 @@ static void ath11k_mac_wait_reconfigure(struct ath11k_base *ab)
  * whose restart was superseded by a crash is restarted while the firmware is
  * still down. Wait for the recovery of the last firmware stop before this
  * restart talks to the firmware, and set @down to the count of stops it
- * ended. Returns false if the firmware does not come back.
+ * ended. In a reset, that recovery ends before the power cycle; wait for the
+ * firmware then too. Both waits are outside conf_mutex, which the recovery
+ * takes to count this radio. Returns false if the firmware does not come
+ * back.
  */
 static bool ath11k_mac_wait_fw_recovery(struct ath11k *ar, u32 *down)
 {
@@ -6633,9 +6636,8 @@ static bool ath11k_mac_wait_fw_recovery(struct ath11k *ar, u32 *down)
 	enum ath11k_state state = READ_ONCE(ar->state);
 	bool back;
 
-	if (ab->is_reset ||
-	    (state != ATH11K_STATE_RESTARTING &&
-	     state != ATH11K_STATE_RESTARTED)) {
+	if (state != ATH11K_STATE_RESTARTING &&
+	    state != ATH11K_STATE_RESTARTED) {
 		*down = ath11k_core_fw_down_count(ab);
 		return true;
 	}
@@ -6645,6 +6647,9 @@ static bool ath11k_mac_wait_fw_recovery(struct ath11k *ar, u32 *down)
 				ATH11K_RECONFIGURE_TIMEOUT_HZ))
 		return false;
 
+	if (back)
+		ath11k_mac_wait_reconfigure(ab);
+
 	return back;
 }
 
@@ -6699,8 +6704,6 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 		spin_unlock_bh(&ar->data_lock);
 		restarting = true;
 
-		ath11k_mac_wait_reconfigure(ab);
-
 		/*
 		 * A crash after the wait that found the radio RESTARTING has
 		 * not requested a restart for it.
@@ -9409,6 +9412,7 @@ ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 				enum ieee80211_reconfig_type reconfig_type)
 {
 	struct ath11k *ar = hw->priv;
+	struct ath11k_base *ab = ar->ab;
 	struct ath11k_vif *arvif;
 	bool recovered;
 
@@ -9430,6 +9434,18 @@ ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 					ATH11K_STATE_RESTARTING;
 	spin_unlock_bh(&ar->data_lock);
 
+	/*
+	 * The firmware crashed again after the move to on above, so no restart
+	 * that supersedes this one was requested. The radio is on like one
+	 * running when the firmware crashed: its queues stay stopped until the
+	 * recovery of the crash restarts it.
+	 */
+	if (recovered && test_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags)) {
+		ath11k_err(ab, "firmware crashed while pdev %d was restarting\n",
+			   ar->pdev->pdev_id);
+		goto out;
+	}
+
 	if (recovered) {
 		ath11k_warn(ar->ab, "pdev %d successfully recovered\n",
 			    ar->pdev->pdev_id);
@@ -9448,6 +9464,7 @@ ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 		}
 	}
 
+out:
 	mutex_unlock(&ar->conf_mutex);
 }
 
diff --git a/drivers/net/wireless/ath/ath11k/mhi.c b/drivers/net/wireless/ath/ath11k/mhi.c
index a6c9ff112c68f..611e461f61616 100644
--- a/drivers/net/wireless/ath/ath11k/mhi.c
+++ b/drivers/net/wireless/ath/ath11k/mhi.c
@@ -282,9 +282,16 @@ static void ath11k_mhi_op_status_cb(struct mhi_controller *mhi_cntrl,
 			break;
 		}
 
+		/* before the driver calls of a restart fail on it */
+		if (!test_bit(ATH11K_FLAG_UNREGISTERING, &ab->dev_flags))
+			ath11k_core_restart_reconfiguring(ab);
+
 		spin_lock_bh(&ab->base_lock);
-		if (!(test_bit(ATH11K_FLAG_UNREGISTERING, &ab->dev_flags)))
+		if (!(test_bit(ATH11K_FLAG_UNREGISTERING, &ab->dev_flags))) {
+			/* a running restart must not count as a recovery */
+			set_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags);
 			queue_work(ab->workqueue_aux, &ab->reset_work);
+		}
 		spin_unlock_bh(&ab->base_lock);
 
 		break;
diff --git a/drivers/net/wireless/ath/ath11k/qmi.c b/drivers/net/wireless/ath/ath11k/qmi.c
index 570a86779fd7e..643745a1a46df 100644
--- a/drivers/net/wireless/ath/ath11k/qmi.c
+++ b/drivers/net/wireless/ath/ath11k/qmi.c
@@ -3231,6 +3231,12 @@ static void ath11k_qmi_driver_event_work(struct work_struct *work)
 				set_bit(ATH11K_FLAG_QMI_FAIL, &ab->dev_flags);
 			break;
 		case ATH11K_QMI_EVENT_SERVER_EXIT:
+			/*
+			 * On AHB this is the only report of a crash, also of
+			 * one during the mac80211 restart of a reset.
+			 */
+			ath11k_core_reset_fw_down(ab);
+
 			/* before the driver calls of a restart fail on it */
 			if (!ab->is_reset)
 				ath11k_core_restart_reconfiguring(ab);
-- 
2.53.0


