Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B041860A5BFC
	for <ath11k@archiver.kernel.org>; Mon, 28 Dec 2026 13:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ue+Yyrox;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OlEUZtzF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ai4B4Au1F1WkKc4i5ZuUzKqRXq0O0vpWW0GcQwwf1FQ=; b=Ue+YyroxDSvZ/6
	6wueAalZ7WIEP/W3+KsVJUeFNU1RUF1Qu9CpR5OsuhBCcUEHpdEZ3mCMUjfsTz3cjCGyTJ359nQgY
	BsumfWTyUsvFznSF09xyu6C2/rSJtZVB3bWpTXNoQP0JgsPdh45B3Spx/V5EmCOW8KjBU7W0O7l1K
	5ysYsd+kbj0sk0JcxeD+szVhVCOoJrwxVHtNKukuhYeFhmDWcErq1rktUDtk7AIubFfHklu76b1uL
	WNOfl6llZTBfAA5oh1LS5T9bWfWOhlHCx1dZGrMKE66Jq52bFLkYKlv6WIuYyYg+c0LrfLnmHDlHE
	u64umTax29WNfJHyGyvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZo-00000002Jck-15Vt;
	Mon, 28 Dec 2026 13:15:48 +0000
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZh-00000002JM8-3lgh
	for ath11k@lists.infradead.org;
	Mon, 28 Dec 2026 13:15:43 +0000
Received: by mail-ej1-x62a.google.com with SMTP id a640c23a62f3a-c5235be7be9so613376466b.2
        for <ath11k@lists.infradead.org>; Mon, 28 Dec 2026 05:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463740; x=1799068540; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ai4B4Au1F1WkKc4i5ZuUzKqRXq0O0vpWW0GcQwwf1FQ=;
        b=OlEUZtzF53P7yxIx4N1W1n3X0U6xP8QNqk4i4woAGG0ufUXqo9q2Hwvry6PY2auylB
         9H0SAKEFNDZ5sFHKKnwdrB661ljIbN2d5JWlaGCIIDUoym9oPtapvUFD7mzmnMhuWKXC
         3eAGgu4y2MZAGpR9SMQeKEZIIj5z/9II5D+k5sPaeXPbdmOEYsJM5oJiuHVFIiYvuqVx
         mZw/kBxQ+8u77Koiucs/EfPKTvRrn5UQl5qdpOY9Oj0wrq3XaDi8yiHO8GtjYg4LH2en
         HehxE9pfHCGXeelrzWWpMToh4LqzhOsiSZk1q0FhDS1F1XNfDati5IPhBSYpCr9Bh4SZ
         09Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463740; x=1799068540;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ai4B4Au1F1WkKc4i5ZuUzKqRXq0O0vpWW0GcQwwf1FQ=;
        b=VgYjwWaDsLj6M0cUAemJv8RNVhtfLIFc17REunrBXxID5M/sdIo94VHy7PeBBpHL7T
         iXMNj+gOXiBOyUXBqUUCZmpBkzz5dOMBjc8543Da00DPqQaj1zAMsvKcKO1M0FpAaACD
         HpJE8lH3qYwhauP6I325cr2y+9JZWyPeo8IyvZdVlfq3APZlQMnDe+uA7c+P6+SSXLJu
         o+r35nUQjP2qc9mmPEmuky8vUesGFktPy8WlXTHRkU1QZ8LPQuKA+Jg6+H6c0n8yACrW
         Cmb3jL612GGlglveigpYlzViM6NNsrsiUODb/s21VPIQCEoi6h4QOIYVsUO0ThxUP6/f
         JTmA==
X-Forwarded-Encrypted: i=1; AL+hErFD8ImrRI2q/sm1cIIUPvwmLtifGFvxbD6/aZhIELMf3USfW7KdX3siw/gT2RDPZTsdbemMAY4=@lists.infradead.org
X-Gm-Message-State: AB4q+uE2OXeUtIZg7tfWF69vU6o8q17R9IrFCLhhDNH+G18NBSyIW9UC
	YuITPy5SqvlZv5Du9owkKHeTLonVsTrrOfl3mhW0hZr/tjFoe6SC1kHAE4J+GIZrLg==
X-Gm-Gg: AZFdTZcaZ8fk7dyBqRJ+BnS6ub23+gBrJ6X6P3r1gH47CPGrtRAJuVKkc4JllDnjf9P
	yL8m3sFGrNb2lcz+mUDTntFQvdaDaOLsuWMAFh+S6X9gLUYt7otVUPZUYNpUDPLkJzVc5r3Yy5G
	U+9aKuncFMdtrJVCgIf0Q7jCWpvGskIWW8H8mHmktd+bOg6prl79R4r28drWoJeY5l92k7w3Yuj
	g8TKWMZlsFW/FKhPIc70xbKZDF0AvxRI0p1a17j13y56lo98g36xe1Gh5NU6Bsji+6f6vJmDg51
	i7M7MmdzfS8fNEdnaQOLodTXwQ3oIJ4N/E9wKfBRCPIjvbfEa9odh3TILCQgB93uct8TvRxSJY9
	zPHmODfZLojQ4Gd/3Op3qEEsoNBvmDYMJjM/8ZLtoxNiMcor/uvrhURhPyj/5tJ5At2011H6tpR
	Eu4NVIFOHj2Q8mxUQCEdyS5Wrc1J0ziHCLWhAaqxIFEH7VoGHlBy6XeiluAweT/gZ7Aetkg5vBp
	88+/+unrzX7onokLqD4X+EokMq/LROfiC8vyoJswyq2Y48PWFxeSH/mA+xaD6kWCb3JxmCxqHDj
	Ug9vGZOTyYoqzMK+6FqaSnDYlLMbx7WgeaV6TD32eaJt/17fDGGJsNYgjWPE7mIiEZnTmXqnAMA
	MSaUoEl+iF7LsIa7Wx7fCBIjFZU6YytdWCtrY9jXDR79r0Hem1+DGAOFoOLfFjip7YqlfvYGJZg
	xiFyjVVyO1L/1/qGzaKY1kRlyIGq7oD6l0w1i/oeRuHw7ia8kwkR4n1M6XeuwQ8uqKH/U6l9/uN
	NItjV+IZIyAU7nz+CdI7t70Ys3yDJ4YXyKymQiOzz0zdwk3RvZaUjciHAMmBcAsXtB5XqzoklMt
	rKMtpqTX/5Re8VAnniDR/Eb+K5wVo3r5x3ER4pGOPsvZTKIq6dYI5+DVBU9YDqQ=
X-Received: by 2002:a17:907:e8f:b0:c59:b602:7c94 with SMTP id a640c23a62f3a-c59ea81622dmr1136361666b.22.1798463740209;
        Mon, 28 Dec 2026 05:15:40 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:39 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	John Crispin <john@phrozen.org>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Wei Zhang <wei.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next 07/12] wifi: ath12k: keep the 4-address mode of a station over a restart
Date: Mon, 28 Dec 2026 14:15:27 +0100
Message-ID: <ee76e58887ba085b44af4390d25858b596c8a53b.1798033252.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798033252.git.julius@bairaktaris.de>
References: <cover.1798033252.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_051542_044591_E902F1B8 
X-CRM114-Status: GOOD (  15.12  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mac80211 tells the driver once that a station uses the 4-address format,
when the station joins a 4-address AP VLAN or when our own 4-address
interface associates. After a firmware restart it adds the station again
without repeating this, and ath12k clears its copy when the station is
added. The new peer is left in 3-address mode.

Keep the setting when the station is added again and send it for the new
peer. The private data of a new station is zeroed by mac80211, so the
setting survives only for a station that had it.

Fixes: 2f57f737dbf3 ("wifi: ath12k: Add support for 4-address mode")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/core.h | 5 +++--
 drivers/net/wireless/ath/ath12k/mac.c  | 8 +++++++-
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index cdb464b91dc86..9de271a55f279 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -538,6 +538,9 @@ struct ath12k_link_sta {
 };
 
 struct ath12k_sta {
+	/* mac80211 does not repeat it after a restart, must be first */
+	bool enable_4addr;
+
 	struct ath12k_vif *ahvif;
 	enum hal_pn_type pn_type;
 	struct ath12k_link_sta deflink;
@@ -551,8 +554,6 @@ struct ath12k_sta {
 
 	enum ieee80211_sta_state state;
 
-	bool enable_4addr;
-
 	bool is_authorized;
 };
 
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 5f5b77f07d997..74dba647661e7 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -8010,7 +8010,7 @@ int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 	 */
 	if (old_state == IEEE80211_STA_NOTEXIST &&
 	    new_state == IEEE80211_STA_NONE) {
-		memset(ahsta, 0, sizeof(*ahsta));
+		memset_after(ahsta, 0, enable_4addr);
 		ahsta->free_logical_link_idx_map = U16_MAX;
 
 		arsta = &ahsta->deflink;
@@ -8159,6 +8159,12 @@ int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 			prev_ab = ab;
 		}
 	}
+
+	/* The station had it before a restart, mac80211 does not repeat it */
+	if (old_state == IEEE80211_STA_AUTH &&
+	    new_state == IEEE80211_STA_ASSOC && ahsta->enable_4addr)
+		ath12k_mac_sta_set_4addr(hw->wiphy, ahsta);
+
 	/* IEEE80211_STA_NONE -> IEEE80211_STA_NOTEXIST:
 	 * Remove the station from driver (handle ML sta here since that
 	 * needs special handling. Normal sta will be handled in generic
-- 
2.53.0


