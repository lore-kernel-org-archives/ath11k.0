Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 428BF60A263D
	for <ath11k@archiver.kernel.org>; Sun,  6 Dec 2026 23:05:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zwN5XzDM;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=X5bQIgq9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HjEng4yF/I2occj1v3jWJSoLIIhHx7Zvi/45/xdYWC0=; b=zwN5XzDMAAch/9
	c0YFVaKjuThtwlUf9NIVNTvhyHYpy1Yq4+nouW2qGVRN38Br9r74h2FFQ5TPiSti1yA7/9f2uUiZM
	PyS7i+A7tt3MBvOOMm7WhapSDUeVd/1+i8wkn/xKwyLv8v8S88MBx6oc73Od8CD3BPGjv2Hj2ZaUj
	qIYFbmJeyvEdiddf2Dq5gfBEuD3pyG9CxdtWd4zsttXJUIqixQzpwSZ8pHW+L/NnnsZ8a1fGVgfJn
	T/bVmrCrw30Q3EEsL5tDkoRHSMklH5kXN8JLWNQBAwxrVmnpT4RS5cDcaDAqf3TVNaabuYqc6MVUa
	aCZ49Whcu1T4egczuFCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLI8-00000004CoO-3eB0;
	Sun, 06 Dec 2026 23:05:12 +0000
Received: from mail-ed1-f48.google.com ([209.85.208.48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLHw-00000004CEO-1lX0
	for ath11k@lists.infradead.org;
	Sun, 06 Dec 2026 23:05:09 +0000
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so3801890a12.1
        for <ath11k@lists.infradead.org>; Sun, 06 Dec 2026 15:04:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598297; x=1797203097; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HjEng4yF/I2occj1v3jWJSoLIIhHx7Zvi/45/xdYWC0=;
        b=X5bQIgq9ub3Sub6hUPD+5iDQKnLaG/wmilgZNvTTxXFT3/In2+cvrZ6L8SnRqUF+Vx
         t5WqZCJQFxmTeCHWwdYWBeNC9moWVloUJjRXnfsTuwp5sz7A80XUJfsYtQmSWostClPN
         XMCAmqynwfJQW8Qe4PNXXH6v3CDJv2sH8wfc5f5XqDlgFxN/6xG3wjIorYuc0G+iMxMT
         4ct1F6DCISXI91KuTQZTR2NGN7iYEt+PfsVsjthbKjHEW+R1C9dAPjAEPnuz8Q7DzL/7
         Lkj/SBtr8hfNDTXCkLNCpJ/Si1+qaummGQwA1UzPi2RDGUg/jiHEU4vgekPz7e6wDIts
         BgHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598297; x=1797203097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HjEng4yF/I2occj1v3jWJSoLIIhHx7Zvi/45/xdYWC0=;
        b=fLgupOHzKZ+sEoJ9TH7kYYPBW1jzq6C+/7zcuewPP/ldPfggAvjS4iuuHj+OzLJaOm
         Ei+nVRhAR0m544fA/2KE7R3veeRPDy/6GXk8bNKxfqjQDr8qzXl+bKX3VQPiZjAbDTF9
         KefZ/RnlyQx985YJnlsxLdsFdjjNPK2zbNIoytMPhjB556iihcsxz3JFu9kkyIuZENZR
         Wsq+eRYAyUBb3cGYXt8IcC4zNGai3v7cRb89hIEl/BhZkt6Op5qfepEEgdYG/BlCtRZV
         dLx3ssWwh0T0RhIpSZM+zCzsm3ErHyYbg2c/sx/1t/pi1qPck1/gbjOnnwqHt8O4TMUA
         ayFw==
X-Gm-Message-State: AB4q+uFP+UXZNvgGAp9pf6DUMnGDt1lhd9jkBXxfMeNS48jbIQoL3sQX
	eP+H7ErONkd/U04CLMLiTLecsvfZFbw9i34UxZWgUZ5RPYquNJG9lORtz3u585drnA==
X-Gm-Gg: AZFdTZfq40Ph5tp5RWmiyTZ8f+3spFpWFeuHEBQph886bux3bze2hS+mWL+Q8LN5VcK
	aU3QK4A6x/v5ySSwfDQ0U1c/FcN3WdORbErZIK//ZhtB0pEAt43ro+mi4Yo2Wn4ivSogwBVJALi
	Bw4oEE9IBDbfwyPvNO7kAG+Sx3mdytHA3tUEwwL7V15eC/IHlSqWeCEnPPy2kChnIcE0SX3KT5s
	zfkriXiL+w2bzmc1j0PraoLI1DFb5tLmW43//y22HSxXO00I8aTZxd/OcdtEU/iNp2PenjUNCgK
	J9hWgCTumuCPtgar6c+2Byz8FUIxJpbbK6OZSs//b9QPJT9+MM2vZsR5gSSc51B6X8aChTfq8XF
	X5+9E6TRliCyKByQH5uNV3344Ee2RPxJoEG438oOiCee6FFRvCJxwAh+0kI+PafeKXY4unaO/l6
	veySIzZDiKmlin8a+EYk+rMbc/XbkoMRyJbOecw2o2FTVbsWWvs8W0IBCWdahOIE29Mcu4GC319
	LyYQkqoRV6HLbKV5Ld8Blq5aIoutWEzQB98ZlvnuJzt7x781dGNy97F4LOM6a4gNw+LswSG07j5
	Lfp13o71zGlP9BF9FP+JRtvwHGoNb2q18OmUHjBO1GwxFAKBrYAtmBJ0Zf73+KkIRaasVjPt+By
	r7H1Zomi635meJXPLvNIVcoe0PsncyPHzQnJxjS5zmjCzv1pWqtLvqsxqSMSE6QeCXqG5M77SW0
	cq8/QFfry81ODihkeS9Nufbm8rC1RBH2st9KGrMHHs4yCj1U/HKzYIp6R3JQSF7hxNAyz6WyUd1
	LTzrQ0cIWOwWMULgqgpIP2OEH/Ib9KzaeWlonjXSerwL6+S8VqtpNXzDuUyIpBxKmupeikyOBWR
	JOyP6Nyf0UYRccaSB9lpRcprhM/vpvEbFvKvY6TGBQs=
X-Received: by 2002:a05:6402:c743:b0:6bc:9f1e:9f38 with SMTP id 4fb4d7f45d1cf-6bcc1c0e469mr4478905a12.43.1796598297146;
        Sun, 06 Dec 2026 15:04:57 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:56 -0800 (PST)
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
	Wen Gong <quic_wgong@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>
Subject: [PATCH ath-next 11/13] wifi: ath12k: clear is_reset before a reset ends
Date: Mon,  7 Dec 2026 00:04:34 +0100
Message-ID: <20261206230436.620621-12-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230436.620621-1-julius@bairaktaris.de>
References: <20261206230436.620621-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_150500_613159_93114120 
X-CRM114-Status: GOOD (  13.53  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath12k ends a reset, in ath12k_mac_op_reconfig_complete() or in
ath12k_core_restart() for a device that is not registered, by
decrementing reset_count and completing reset_complete, and only then
clears is_reset. A firmware crash reported in between queues a reset
that finds reset_count back at zero, does not wait, and sets is_reset;
the late store of the ending reset then clears it again. The new reset
runs with is_reset clear, and its ath12k_core_restart() does not
restart the hardware.

Move the two copies of the end of a reset into ath12k_core_reset_done(),
which clears is_reset and fail_cont_count first and orders those stores
before the decrement with smp_mb__before_atomic(). The
atomic_inc_return() in ath12k_core_reset() is fully ordered, so a reset
that sees the decremented count also sees is_reset cleared, and its own
store wins.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/core.c | 33 ++++++++++++++++++++------
 drivers/net/wireless/ath/ath12k/core.h |  1 +
 drivers/net/wireless/ath/ath12k/mac.c  |  9 ++-----
 3 files changed, 29 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index 6e0bb1fecc09e..f29935b2253a1 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1679,6 +1679,30 @@ static void ath12k_core_post_reconfigure_recovery(struct ath12k_base *ab)
 	complete(&ab->driver_recovery);
 }
 
+/**
+ * ath12k_core_reset_done() - end a reset started by ath12k_core_reset()
+ * @ab: device
+ *
+ * Called once every radio of @ab that the reset restarted has reported
+ * its mac80211 restart complete, or by the restart work when the device
+ * is not registered.
+ */
+void ath12k_core_reset_done(struct ath12k_base *ab)
+{
+	ab->is_reset = false;
+	atomic_set(&ab->fail_cont_count, 0);
+
+	/*
+	 * A reset that starts once reset_count is down sets is_reset; order
+	 * the stores above before it. Pairs with the atomic_inc_return() in
+	 * ath12k_core_reset().
+	 */
+	smp_mb__before_atomic();
+	atomic_dec(&ab->reset_count);
+	complete(&ab->reset_complete);
+	ath12k_dbg(ab, ATH12K_DBG_BOOT, "reset success\n");
+}
+
 static void ath12k_core_restart(struct work_struct *work)
 {
 	struct ath12k_base *ab = container_of(work, struct ath12k_base, restart_work);
@@ -1693,13 +1717,8 @@ static void ath12k_core_restart(struct work_struct *work)
 	}
 
 	if (ab->is_reset) {
-		if (!test_bit(ATH12K_FLAG_REGISTERED, &ab->dev_flags)) {
-			atomic_dec(&ab->reset_count);
-			complete(&ab->reset_complete);
-			ab->is_reset = false;
-			atomic_set(&ab->fail_cont_count, 0);
-			ath12k_dbg(ab, ATH12K_DBG_BOOT, "reset success\n");
-		}
+		if (!test_bit(ATH12K_FLAG_REGISTERED, &ab->dev_flags))
+			ath12k_core_reset_done(ab);
 
 		mutex_lock(&ag->mutex);
 
diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 56b509841126f..f52f50edbeb2a 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -1297,6 +1297,7 @@ int ath12k_core_fetch_regdb(struct ath12k_base *ab, struct ath12k_board_data *bd
 int ath12k_core_check_dt(struct ath12k_base *ath12k);
 int ath12k_core_check_smbios(struct ath12k_base *ab);
 void ath12k_core_halt(struct ath12k *ar);
+void ath12k_core_reset_done(struct ath12k_base *ab);
 int ath12k_core_resume_early(struct ath12k_base *ab);
 int ath12k_core_resume(struct ath12k_base *ab);
 int ath12k_core_suspend(struct ath12k_base *ab);
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 51ee44e72abf0..cbd9a770a335f 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -13650,13 +13650,8 @@ ath12k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 			/* When there are multiple radios in an SOC,
 			 * the recovery has to be done for each radio
 			 */
-			if (recovery_count == ab->num_radios) {
-				atomic_dec(&ab->reset_count);
-				complete(&ab->reset_complete);
-				ab->is_reset = false;
-				atomic_set(&ab->fail_cont_count, 0);
-				ath12k_dbg(ab, ATH12K_DBG_BOOT, "reset success\n");
-			}
+			if (recovery_count == ab->num_radios)
+				ath12k_core_reset_done(ab);
 		}
 
 		list_for_each_entry(arvif, &ar->arvifs, list) {
-- 
2.53.0


