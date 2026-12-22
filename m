Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEEF2606A336
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 20:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O/YDtfgo;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HltZ1PBJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=O/TxM5zQRUBnw8SHtXNYpoI7raU7A5tYv7a7KU6Bh6s=; b=O/YDtfgodFmw6a
	YEJoWU4VmXrb9ep4mHL7VHrmbXNGas0Olxi/6M8RQ6aUR7bPAeSQan0qbfhVv29czhF64fCZ5On3x
	tZ3MEmkj6xEa+wTivD+7oi18nsRN5gNIpCfnrEnXUiVg5B2/gNwDheNNcqe8wcoxbNonlqH4GoFRi
	19yWC/trGSEXpPOxfB5DbefRfKrunylMn7IIGlTTp0602wCrIklXM3f0T4Lbtzkp5LQB0d09d2Ah4
	QxpnBU87finATqvOe7VZw7UHXx5cDXymfRZSuI5xOiNU8XG11xl/Q+WehjE2sKhDLQwFMROl88b6W
	pzdIE+P+eahStpQTjAsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6YF-0000000BUP1-1b5Q;
	Tue, 22 Dec 2026 20:33:39 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6YA-0000000BUKB-0zwk
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 20:33:35 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c566cf8359cso200032066b.0
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 12:33:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797971612; x=1798576412; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O/TxM5zQRUBnw8SHtXNYpoI7raU7A5tYv7a7KU6Bh6s=;
        b=HltZ1PBJWKvcyhXJg/1mSBYMBPiCs1hz9pPLfGY5d0euN3kPKXBu2k5qix/x7AyGDT
         c8VXSc6gyPa1OIZ0qJQODj0/gscwX5+u0zgWOPQC2YJ21Zah/uV+FCJp77ZAL+DCPfIU
         vVOdglGIAoApO3OvC7xX/zD84sCG0VNL7RUbb5b5/iw1oJVsjgg8YSuqT38OVS4p2CJB
         zq+uHEuEjUkNGCk7c/BBJa40ZMo8Qj7Bv5OM3VIXjzgVxx3atiD0k9y15seHLyeh8O7q
         aZulL2ZpVIWQ43Qw1PwqV5noFwLu/IKvqpImySiHQhU5QWF+V1EKUNozekYvvXA48rNh
         DEug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971612; x=1798576412;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O/TxM5zQRUBnw8SHtXNYpoI7raU7A5tYv7a7KU6Bh6s=;
        b=SSte7xnwQ/dtvYnCgjbi5c6XSQ8jXg5i11MpXi2fPBxFPCHRrybxaZmsAoRgfw2MtI
         WRp5TaCCaiS8aoxYM+/HEZdfV7IU+/aQZm1KwovMQcyyUT4MwgJEB4FOAb0rAKA/T3Xv
         ZaecH8HPjh83eQ5U0+betFExQ/yPsJ7u+3hiNSUfY436iYMzRs2+1PtTxT4lJ2NO4BlT
         zFLhlN9fRrDedE75A6JBcHzTFG3eDRB/Unmo0WM3HbdbP1ZLAP1iIqOup7WONbMiA3uR
         mKU4S7s8gjFyemXG5rQDE6CQVZ75YV5ETfqqu2KosJZTX4RO1y2Y9YuALUvwYZaUs4S7
         c7xw==
X-Forwarded-Encrypted: i=1; AL+hErFnGOvw9ubH8CRrJG4DbKVvOgjOXFIsfbnnhCO6Wvnkas0GP09zm3jmNjgK19Ul803MjEkQk4U=@lists.infradead.org
X-Gm-Message-State: AB4q+uGb2FCsWeeY8REBbdBVms/JtS9M/JIv9iRDxPk62yKW/hAX30Sd
	TKd8axK25pttaztlV9MSAlhhJcpGYnJ0WU+Y0ZpBu9IqlU8wP2c/147CxmRtKOBDPQ==
X-Gm-Gg: AZFdTZdHU07AK6zyvK9VFKUj4hnJZWFZDUugODT0XAleazOXlgEKGlczOOumhJHHSqK
	PnT8opZpT7DEWNEab0x5ppa4jJHnAKz9EzVr9mZ0NisGJKkCjw79VMIOa5/BtrTrBekry7uyTpx
	ZEg07FXdNOeSvWYUFC1k2DE5oVFMoqTSlw95/TDczR5y2ZVrmeS6i7ev5wM4vM7JuHycFyw6/16
	c8AZ2l/04RYnEpxAE0BVZvQygykB8NWYN4wNvtVbGqM1LzZocZpPeNdz63dK7jExaedaCzPEC9V
	D1/kJZvhcA4auixkJnOJpslExgNJdprtogjWWtm6lrY5UK/NiGPVzzZECf4takKh6wcGnA7Xxdc
	3RuIgaapUm839lJQ2ZiEuOmDUbN8/Ixm7wZoQ5kKr3XrpKxQsyTRPvbfnMXsXZMJooGNE2JTohS
	3uZFIgopzfiDkqDualQCa2/7zp4BqEUwl0Bwft8BjqESMKaE/1r6cIAq38khHOorh65T0OueegQ
	xM0d/bDFDUitRG1gkabDjl5irPqig+tk5Fs+wMcvCoWaHpfjyJLJawTT7MmffmpkcFSROElVg9i
	Ya5sfKEVizkLj3FTw4VoD7yq1ladxHK+lOb0o5OzwnJmRZWdhNm0n3zsZeX0fWARHOULFd1mDvK
	rVtHt36sf8cBy1pIK0h4zOiH1HVE6gZ8kR97z+H4zqUeQ3+lK+vI+zvPI1ScZZ+x7J3COqhC92Y
	LKjqduqo7P566j1TWINUBOM4tUVweMMfWO459nooUnf474DF+bXZUSDKYe7RE9RwjFeRLS+vQha
	t14Y/7SSrz+ycPwgJyBPerTASosS2K57SRTm3/sukEWqyy+atsuBXomRzLMn9Tk4lBl3inKHtUE
	N9bjXXFkZSfVZbMlIFnr05lMBw6tTvHDKCafhc+FOMAIfLXov0eX
X-Received: by 2002:a17:907:728b:b0:c55:dc4a:c2c8 with SMTP id a640c23a62f3a-c59ea8258b6mr220371566b.38.1797971612295;
        Tue, 22 Dec 2026 12:33:32 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632c41sm272450066b.52.2026.12.22.12.33.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:33:31 -0800 (PST)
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
Subject: [PATCH ath-next v2 1/3] wifi: ath11k: skip unknown hardware modes
Date: Tue, 22 Dec 2026 21:33:25 +0100
Message-ID: <20261222203328.2715260-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222203328.2715260-1-julius@bairaktaris.de>
References: <20261222203328.2715260-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_123334_298628_8DF47771 
X-CRM114-Status: GOOD (  10.96  )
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

ath11k_wmi_tlv_hw_mode_caps() indexes ath11k_hw_mode_pri_map[] with the
hw_mode_id the firmware reports, without a range check. A firmware or
board data file that reports a mode above WMI_HOST_HW_MODE_MAX reads
past the end of the array, and the result decides whether that mode
becomes the preferred one. Skip every mode from WMI_HOST_HW_MODE_MAX up,
as ath12k does since commit 1e9b1363e2de ("wifi: ath12k: avoid array
overflow of hw mode for preferred_hw_mode").

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/wmi.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 82f85df481cbf..8dddba877aff1 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -4776,17 +4776,19 @@ static int ath11k_wmi_tlv_hw_mode_caps(struct ath11k_base *soc,
 		return ret;
 	}
 
-	i = 0;
-	while (i < svc_rdy_ext->n_hw_mode_caps) {
+	for (i = 0; i < svc_rdy_ext->n_hw_mode_caps; i++) {
 		hw_mode_caps = &svc_rdy_ext->hw_mode_caps[i];
 		mode = hw_mode_caps->hw_mode_id;
+
+		if (mode >= WMI_HOST_HW_MODE_MAX)
+			continue;
+
 		pref = soc->wmi_ab.preferred_hw_mode;
 
 		if (ath11k_hw_mode_pri_map[mode] < ath11k_hw_mode_pri_map[pref]) {
 			svc_rdy_ext->pref_hw_mode_caps = *hw_mode_caps;
 			soc->wmi_ab.preferred_hw_mode = mode;
 		}
-		i++;
 	}
 
 	ath11k_dbg(soc, ATH11K_DBG_WMI, "preferred_hw_mode:%d\n",
-- 
2.53.0


