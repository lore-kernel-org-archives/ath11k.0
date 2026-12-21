Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9FA8606A336
	for <ath11k@archiver.kernel.org>; Mon, 21 Dec 2026 23:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P55J2m45;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=AxpJTDru
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=IOTw1HLO6A1bwMhjeHcqne9iTQTd2Rby6VH1bWwD3FI=; b=P55J2m45svWRvBUC6djEUI1QCs
	GAExR7y+MGZmylhH4pZd8dvhZndnQSuxn9924P3md+KtSFw/a5/9rwSm+/p9/c+gyCRHXnJbSbwKE
	fHzvgke5lTvJnNh9DnhEnz/GqJ6iLhe9Ad40zLMSy6+UAmEUMZ+iB6AAd+PlCm/ibpQXCJPvNpSUG
	PFK3U1uynYu+SLJ8VGzafUKN0BRfs8FE8VyhCTyO3n9gi79xEzX4bcOoANQElFhK+qu2pl6gVSIwQ
	FWnPyeedpzuX08TtQEHVoSzhApbxTCaIMiyWMzzSRJpFi6Hx+2qrkx9XLjkhflf/DvGC4XrRSrXG0
	m7P9X+rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfmsR-00000009LEI-2D93;
	Mon, 21 Dec 2026 23:33:11 +0000
Received: from zg8tmja2lje4os43os4xodqa.icoremail.net ([206.189.79.184])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfmsP-00000009LDw-0OXU
	for ath11k@lists.infradead.org;
	Mon, 21 Dec 2026 23:33:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=IOTw1HLO6A1bwMhjeHcqne9iTQTd2Rby6VH1bWwD3FI=;
	b=AxpJTDruUiO2I5R03Wq/fjLXGMa2Z5nV3XtSyncq28IOSiNTkiXZG8ghnB6NuC
	S36hbgpaiQzawTgn0zpLGOBxws8Hoh7T1XVhlMHqhaHnpMRhkoF0R4Mgoob4JXUY
	QIq9bHC3uu9tNdZTdRFSXI5wxZP8N9K3dq7PSV5P6rRSg=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgC3rBcwtylr4eaLAA--.31027S2;
	Tue, 22 Dec 2026 07:33:04 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wDnk1kutylrt2gzAQ--.48240S2;
	Tue, 22 Dec 2026 07:33:04 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] wifi: ath11k: release conf_mutex around scan.timeout cancellation
Date: Tue, 22 Dec 2026 07:33:02 +0800
Message-ID: <179789598239.243262.8331506807951988639@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: Bw4BCgC3rBcwtylr4eaLAA--.31027S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7Ar1fCF4DGw47ZrW7Xr17GFg_yoW5JFykpF
	Z0934DJa4UZayjvr1DXrWxuFW8G3Z8KFWUKr45t34rZF1kKF1SvF45Wa4qqFs0qr4DJFW2
	vr4YqrWa9ryvg3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkSb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r1j6r4UM28EF7xvwVC2
	z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62
	xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AIYIkI8VC2zVCF
	FI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VCjz48v1sIEY20_GF4lOx8S6xCaFVCjc4
	AY6r1j6r4UM4x0Y48IcVAKI48JMxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE
	74AGY7Cv6cx26r4xMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr
	4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxG
	rwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8Jw
	CI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Cr0_Gr1UMIIF0xvE
	x4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxUT5fHDUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQUICGspRmUIMwAAse
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_153309_138269_96A73C00 
X-CRM114-Status: GOOD (  10.02  )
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FROM_LOCAL_DIGITS,
	FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_core_post_reconfigure_recovery() acquires ar->conf_mutex and
calls ath11k_core_halt(), which calls
cancel_delayed_work_sync(&ar->scan.timeout) while ar->conf_mutex is
still held.  Meanwhile, ath11k_scan_timeout_work() acquires
ar->conf_mutex to call ath11k_scan_abort().  If scan.timeout fires or
is running while recovery holds ar->conf_mutex,
cancel_delayed_work_sync() deadlocks.

ath11k_mac_scan_finish() already transitions ar->scan.state to
ATH11K_SCAN_IDLE and completes ar->scan.completed under ar->data_lock,
so any running ath11k_scan_timeout_work() exits immediately once it
acquires ar->conf_mutex.  Move cancel_delayed_work_sync(&ar->scan.timeout)
to the end of ath11k_core_halt() and temporarily unlock ar->conf_mutex
around it, matching ath11k_mac_op_stop() and
ath11k_mac_op_cancel_hw_scan().

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 drivers/net/wireless/ath/ath11k/core.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 766ae27306f4..689d92fcac7d 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2373,7 +2373,6 @@ void ath11k_core_halt(struct ath11k *ar)
 
 	ath11k_mac_scan_finish(ar);
 	ath11k_mac_peer_cleanup_all(ar);
-	cancel_delayed_work_sync(&ar->scan.timeout);
 	cancel_work_sync(&ar->channel_update_work);
 	cancel_work_sync(&ar->regd_update_work);
 	cancel_work_sync(&ab->update_11d_work);
@@ -2387,6 +2386,10 @@ void ath11k_core_halt(struct ath11k *ar)
 	spin_unlock_bh(&ar->data_lock);
 
 	idr_init(&ar->txmgmt_idr);
+
+	mutex_unlock(&ar->conf_mutex);
+	cancel_delayed_work_sync(&ar->scan.timeout);
+	mutex_lock(&ar->conf_mutex);
 }
 
 static void ath11k_update_11d(struct work_struct *work)

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0


