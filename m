Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D39606A33D
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 20:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uqcq+6lj;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZbhH3l7j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RBFcMDYUaQCKKPMkuBlJIH5BC3lSm/NDpFOCrZBEUTE=; b=uqcq+6ljPFVUyJ
	DTF0xvQ/p2Irq7lZ/2ZN3kHdD1dl4Y4EKuhhg5QgV3botWwYLRCwBfGdxSMYn4kehBPT54XicyjJ9
	IYcYNdiFoSi1IXIu+2IsptD+oBTzCwIVbNaVM+bifqURdkpqY9UeDBtKe/uSZif7JDVDYgs8RWbxN
	76RTcbugNNFqnq8kPB9Tb0gcs2rFa8cS6zlaXhG2kKdbTaHt/xLNUUSNFtOvNz7J5nXMEmItCXlG+
	7z9D4kXGKwJkjA5wMRUb8Z4lfDPAP7jCjoPzXc4Q7LKRvLlxAHEyfPXcK8q+xCXLnGHkWUwjNsE9c
	DyIof02gE8HeMMwnkXEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6YF-0000000BUPX-2Lme;
	Tue, 22 Dec 2026 20:33:39 +0000
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6YB-0000000BULY-3XJl
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 20:33:36 +0000
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c559e9bf774so161473166b.2
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 12:33:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797971614; x=1798576414; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RBFcMDYUaQCKKPMkuBlJIH5BC3lSm/NDpFOCrZBEUTE=;
        b=ZbhH3l7jywDvBA90NMVOwu8qFF270m23ozYSUp3k7H3iMsz4tJH0I9ZJGUet8bL+9l
         hjvAFXjPB5CAMCN6kQuZEt0AT8oy1Q4DlapJuHyvdtQdWzl2Jv9cTjgPn6X/fBez+tla
         O2emL2Zz4qKc418jfIG9IGSvPpwoCrNpMUnt5vMCOHMsnJcE0PB8CY04tLusxjsh1Qb/
         ikyz2KF53AR5rmea5OcfVdF3fkVmI8ciozv6YmF0/cK4eYbvpnEzMKDjy+V02xTLPlae
         bjNGoiC4RgCRajQdNXdTiQoeR2mOfPj4dwT8pS3fpk2QoPqib9k3MTIn+Kv85UxXNGmg
         KNzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971614; x=1798576414;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RBFcMDYUaQCKKPMkuBlJIH5BC3lSm/NDpFOCrZBEUTE=;
        b=akP1BiKyfUwCB2XxCOn6JnlVHjgwehcfCFwQ+KS4zVpYAGyXjEHGQl3p8Z9qLp2Q64
         ND4Bm78XmLEEvUg8Je2tfv38HOI6kPWfOyBD6eARDFGFv5J4qLPYCoNHTitMsLlclfsm
         QCfMsMqstr1UaAeQsaXaHW1kySJzDWvOuMO+06RxHHhzRIMmKVFsrtJSDHOsQ9gMMNI/
         +eqY4YjYplN3sVpJdOj7FUQc6zNQm9j4Yy1HOPwbd67GP8PJJF3QMJWfq84Wa/kIgMIF
         6JRjJgk45n/NjNTkv+j2rZsidaXZsozt1NjIgQxg5VOg4RRrLEc6wAxMIizEqzqYHsTR
         0XCw==
X-Forwarded-Encrypted: i=1; AL+hErHWkF8yKbEzN1UeGlE93PWfl64iAA8gl3YMni/WLal776DqLESnpSMwlxHCAWKk3tn4JLcW62Y=@lists.infradead.org
X-Gm-Message-State: AB4q+uEdLUCedzxbiPtTxlM+hJOsA7qoOXFDiNpAAwZAknV4/bNNlz7Y
	pxki9zG+2aFx/BrZRtzJlJNMPsM13Qz9/qZk3Rmlhpq60Ne+5OwlkgKFNX2yRRSnJQ==
X-Gm-Gg: AZFdTZc80Nr1sHWD1M47c6ho8qdqKXB8mNMmc5KURRPHXgqAVbwhotXasw39kI3NJ8F
	nwEPVOMaX2eXUsDlHlUTEKRUUviRrm9K4d9xtaMwgJQ0bJ36s+8zcfZJ1P0pcYBe+DliooMlVmQ
	f6z97Oqo8PRrvus8KEeIa6yahW7cQsluG8DqANboKolK3znEEmHLhFcD2SsBm8gXqfTHEXWLZv0
	mSlJ0sjvGUXew4u+grzOF6Wy+BlTke3d+zqeNm5bHUuP9IMswAIyDmcuKstGRO+VaZ59HzjtGG5
	P/RXXkKSSbA64ToApu9kfLMNJn4CxB9ZWksLpNjjNXxrJB7492W+d7SvsB2ffbthrDlXJGbZ0hw
	9ey7PHynJIPoy4CsER5sDEbOOsJRu/NsJh/vjRxXJJW0fg/sEfCCblwHLuioZ5W847dQsUd7x4X
	j5RVBVrq26pzHSvKgNSVkDSHVObYRQlA/IG364bNXJWSZTkRuaaaQlkns+L5m88UpSUDs+KdtSo
	HFf6Wxp//oW5ws0Om/4O5YnUHDyrmsTOt5H0VHxBvf1dInDAPxdUtGA8VO8xbsJpsOQ/sG/gYlY
	qhw4/i7T59dd8T8O6glXOoAIXR+R2BPusdTj8ZFIrLabLW2YOYw7BKz8cSH8rFln8UqHryE8g8q
	B/9gviJeAXLFiY+cj88/4iG2nc5VlQRJNuFFOR+UDIPEBFlYqCb21XPm+C4kcQQKxnZ7+B//boW
	0EbC0PDNgrIyFIVx6QLArejaiI6FfiCBBoE4S+KDAgHNPyXD87QAbo1TQrFLxu5svbn3AwmUn8V
	4HzGBMZVp47dSsnmDpAdck1R8xs3Px8wJq5aivhTscRUuQpGI1TJd48T6FiS7qOB8TJiTTw9G8p
	BBvaD/67bQrNSIXS4U7u742FNC6zVyLT8eZC/lWzDCxhyww9F8K0
X-Received: by 2002:a17:907:e8e:b0:c56:c702:9c1e with SMTP id a640c23a62f3a-c59ea5e313emr272725766b.4.1797971613828;
        Tue, 22 Dec 2026 12:33:33 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632c41sm272450066b.52.2026.12.22.12.33.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:33:32 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Semih Baskan <strst.gs@gmail.com>,
	John Crispin <john@phrozen.org>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>
Subject: [PATCH ath-next v2 2/3] wifi: ath11k: ignore regulatory info of phys outside the hw mode
Date: Tue, 22 Dec 2026 21:33:26 +0100
Message-ID: <20261222203328.2715260-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222203328.2715260-1-julius@bairaktaris.de>
References: <20261222203328.2715260-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_123335_896892_D2E853D0 
X-CRM114-Status: GOOD (  13.75  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Semih Baskan <strst.gs@gmail.com>

When it starts, the firmware sends a regulatory event for every phy it
reports, also for phys the selected hw mode does not use. On the Zyxel
NBG7815 (IPQ8074) the firmware advertises DBS with phy_id_map 0x3 and
DBS_SBS with phy_id_map 0x7, and its events always carry num_phy 3. With
DBS selected num_radios is 2, so the event for phy 2 takes the fallback
path in ath11k_reg_handle_chan_list() and hits its WARN_ON(1):

  WARNING: CPU: 0 PID: 0 at drivers/net/wireless/ath/ath11k/reg.c:828 ath11k_reg_handle_chan_list+0x230/0x2e0 [ath11k]
  ath11k c000000.wifi: failed to process regulatory info -22

There is no radio to apply the rules of an unused phy to, so drop the
event, as the single_pdev_only case already does. A phy ID at or above
the num_phy of the event still goes to the fallback.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Semih Baskan <strst.gs@gmail.com>
[julius: say that the events come when the firmware starts]
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/reg.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/reg.c b/drivers/net/wireless/ath/ath11k/reg.c
index 1030e119fd903..37be563d8de68 100644
--- a/drivers/net/wireless/ath/ath11k/reg.c
+++ b/drivers/net/wireless/ath/ath11k/reg.c
@@ -910,15 +910,27 @@ int ath11k_reg_handle_chan_list(struct ath11k_base *ab,
 	if (pdev_idx >= ab->num_radios) {
 		/* Process the event for phy0 only if single_pdev_only
 		 * is true. If pdev_idx is valid but not 0, discard the
-		 * event. Otherwise, it goes to fallback. In either case
+		 * event. The firmware also sends the rules of phys that
+		 * the selected hw mode does not use, discard those too.
+		 * Otherwise, it goes to fallback. In either case
 		 * ath11k_reg_reset_info() needs to be called to avoid
 		 * memory leak issue.
 		 */
+		u8 num_phy = reg_info->num_phy;
+
 		ath11k_reg_reset_info(reg_info);
 
 		if (ab->hw_params.single_pdev_only &&
 		    pdev_idx < ab->hw_params.num_rxdma_per_pdev)
 			return 0;
+
+		if (pdev_idx < num_phy) {
+			ath11k_dbg(ab, ATH11K_DBG_REG,
+				   "ignoring regulatory info of unused phy %d\n",
+				   pdev_idx);
+			return 0;
+		}
+
 		goto fallback;
 	}
 
-- 
2.53.0


