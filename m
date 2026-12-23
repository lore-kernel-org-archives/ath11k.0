Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 715BC606A338
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 06:45:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jeaNMEm/;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=m2K358Z7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6pQd5ll7puDGV/HG8oYSP0LbvNkPcsBYARBsZfHmn4U=; b=jeaNMEm/Qh0RB+
	ub7lMvhIbKQaaZI3K9lrdqYwvd7QSBm02ARQD0JE8FWe3jNTnoZx6MIXb99SFwVC7n9azm84Ho9WK
	2MqlhDmveyXsKzgcLD6CmEM3Y49QHEWwOVLO8wkPKRDs4BQJVyMXlrmj4uBciyNIQvmERhvwVOoVG
	3M9hpoG4iSVjJWfvNFC3p26Y67LyjRwU8x504EQMR/Um65aFi9sexiZHPvdfX+7x0TW4yr7wXi4RP
	J95JOs9gklc1nzaY4NhDltB4qmNLOgpY3obsDJVVlTeMcaNXRhBWhsH8G2W8SFJuLIEzAkA3UKpVl
	r8bH80ln70SMOH4lUm2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG5v-0000000Cd9V-0Jef;
	Wed, 23 Dec 2026 06:45:03 +0000
Received: from mail-lf1-x130.google.com ([2a00:1450:4864:20::130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG5o-0000000Cd7b-3gu3
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 06:45:02 +0000
Received: by mail-lf1-x130.google.com with SMTP id 2adb3069b0e04-5c56e8381bbso1741521e87.1
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 22:44:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798008295; x=1798613095; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6pQd5ll7puDGV/HG8oYSP0LbvNkPcsBYARBsZfHmn4U=;
        b=m2K358Z7sVqLrixt14d9HB4EJd4QuwmONHCwdZMWWMGK7i58OoLtBkt8bJALD+th0Z
         rXryMYX9PDESe2nflCe2q/DPiMKFXpH7nN4zcTBuhwtHIBKbOBiMefetgG3FFgBGJgy/
         +WDfyn+cKCNLNDPmDmULl0Ncrf+IdCn162VzSr+IA3BkHSLL0rCLlQRHZw8pqk7zw9+z
         +Q4acVWAhCakgCanSO+4AvhHKPkijNCkkdVrLuEL4odnxjEHD2DcH7hvy3myBFJ4Ncof
         wtButim9eBjkFvNlx0TctrI9X4I1/BKotYivBff7kfjJJjB6p4yfHF3L0F4a4F8GF8h1
         MPPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798008295; x=1798613095;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6pQd5ll7puDGV/HG8oYSP0LbvNkPcsBYARBsZfHmn4U=;
        b=tf0GmKLL5hxogRxtdlSUBZtrvGzkdlhdNlPGoL8Swg4CjfaMfbBw6MVVvKKw17tlXA
         wFkfAwiP9whLxKTVsblMao1B2W6za0lGiGHTu+SwtcgGQm0+aHv43PknGSc4Loj+g8af
         U9Ah7vNoyHr/PAQb3KySpW57SM2be8x17N0HCX8tQ1up6KAZBBOi424xWw+BNsm5/n6C
         0HROBBbmYv6m8JP8kpGjABOmOdQNjt9pcjpojJUruCMMc2squaLS4DooI6JxzSCaIyzv
         tDuOtslnMMsD+KZEGjG6gGuWgbUjqHeQ1QiEROIdOMDEQN73ZHh5JlvLuvdg1sKjvFz/
         A9/A==
X-Gm-Message-State: AB4q+uFc0KXE4N3A1PbycU2jlowATu5M4SlQOU6gvxmdmRZ+p2T4cwL8
	hG/uY2sKaW9nrim7kqvRmVtzArMuZ3QimR/N3osxJ91RQQk066pWUimi2Igj35pbqK82JuQNFbv
	wDoSZTGIe
X-Gm-Gg: AZFdTZca0nwh7EvclILzeyvA1FjmZLX/u5sMa2kmPj5XqabRVhcelmS9Zy5vNmx+ARQ
	5z7JQpm1yH/CA79MbfUql4RnxK6ue/6ry1A4/Wq0rhYV3z6rd/XpI94vhD98JtkLf2YDDerCilS
	vL2wvBb0ZdQ/d5In1E/hn1RhxGUPkeSKj6CIuUpL9JXI3oO7F86cf9kCDS9Z0UxrxSeeFz6WDSN
	WKc2VbD13eEgZ8+vMAF+rQFKQXsM2bVEP9p73ck49NXcbWmmf0YHn329YEEZJ1QPbB7MBLfL637
	R0VEN0ukOnpzG8saYWJevrCkVV1W0fxPwmt5sfWIs9bcAAoTMXgMTCke3LAOsd5FhmDD4sMJHNu
	C27BLPSi4f3/BOdX4MGJ8WFkp0F3b+EygLjLziO02s3YpHHrL47N+9PVoh7f0tsRobeVhCvErz8
	WIEAx4mPIK4smpZD3oL3Hv75ttcD10hnoT+CVe+ubiyIXkrpZwiEazCDxoQb319UsGi+f8yvKWW
	ZHWqOCS8AEQjj9alADIy1cjh9SZqCzUWGjeVAsKk1SQfpYy0QVMa7qgCYv/UK3XhAgtD93+ylCF
	UJifj0zfjWrkTFAEQZOBlBRo4zu8DgwmEt2N9jrJrvLcLDZETimrF/KzmWzHxTiXVz5GJMSHrDY
	V7HgysNTncsqUXgIpfMcfcOFquDQj5ENKWx4lKybYp9DApIN7NTVulyeXT05hxJG8ITQQD2yLwr
	JDfu59DGQDqU1uRfwPKc/0RWLtK6lSAmZu09iLn976fC8MbLTNrzVDv0Dj8mADr7+sUnnKIRcNo
	ox7COa42uuH6BIIrNbVJ24tnQqmf9j7up3C6qcJbJRY/46QtNoJXlwAce6it2Zo8n6CyX1ki2Qw
	hHvr3s1rypOPvcn4n+tDSoEnw2Q7gR3Row==
X-Received: by 2002:a05:6402:3717:b0:6bd:37e2:d068 with SMTP id 4fb4d7f45d1cf-6d2ff300e76mr2729194a12.8.1798007900970;
        Tue, 22 Dec 2026 22:38:20 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d51b307850sm53328a12.2.2026.12.22.22.38.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:38:19 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	John Crispin <john@phrozen.org>,
	Kalle Valo <kvalo@kernel.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 1/6] wifi: ath11k: keep 4-address mode over a recovery
Date: Wed, 23 Dec 2026 07:38:11 +0100
Message-ID: <8547d4aeb5b63133837eabcba2cebf193ae07b8a.1797994692.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994692.git.julius@bairaktaris.de>
References: <cover.1797994692.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_224456_940149_AD2FE00B 
X-CRM114-Status: GOOD (  14.28  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mac80211 calls sta_set_4addr() once, when a station starts to use
4-address frames. A recovery adds the station to the driver again without
repeating the call, and ath11k_mac_op_sta_state() clears its data,
use_4addr_set included. WMI_PEER_USE_4ADDR is then missing for the new
peer, and multicast frames to it go out with the metadata of the vdev
instead of the peer, although the interface is still in 4-address mode.

Keep the flag, and set the peer parameter when the station is added, as for
a mesh station.

Fixes: 34c67dc36641 ("ath11k: fix 4-addr tx failure for AP and STA modes")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..f94ca58ea26fa 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -9867,14 +9867,14 @@ static int ath11k_mac_station_add(struct ath11k *ar,
 		}
 	}
 
-	if (ieee80211_vif_is_mesh(vif)) {
+	if (ieee80211_vif_is_mesh(vif) || arsta->use_4addr_set) {
 		ath11k_dbg(ab, ATH11K_DBG_MAC,
-			   "setting USE_4ADDR for mesh STA %pM\n", sta->addr);
+			   "setting USE_4ADDR for STA %pM\n", sta->addr);
 		ret = ath11k_wmi_set_peer_param(ar, sta->addr,
 						arvif->vdev_id,
 						WMI_PEER_USE_4ADDR, 1);
 		if (ret) {
-			ath11k_warn(ab, "failed to set mesh STA %pM 4addr capability: %d\n",
+			ath11k_warn(ab, "failed to set STA %pM 4addr capability: %d\n",
 				    sta->addr, ret);
 			goto free_tx_stats;
 		}
@@ -9960,6 +9960,7 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 	enum ieee80211_ap_reg_power power_type;
 	struct cur_regulatory_info *reg_info;
 	struct ath11k_peer *peer;
+	bool use_4addr;
 	int ret = 0;
 
 	/* cancel must be done outside the mutex to avoid deadlock */
@@ -9973,7 +9974,12 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 
 	if (old_state == IEEE80211_STA_NOTEXIST &&
 	    new_state == IEEE80211_STA_NONE) {
+		/* mac80211 adds a station again after a recovery, but does not
+		 * repeat its 4-address mode.
+		 */
+		use_4addr = arsta->use_4addr_set;
 		memset(arsta, 0, sizeof(*arsta));
+		arsta->use_4addr_set = use_4addr;
 		arsta->arvif = arvif;
 		arsta->peer_ps_state = WMI_PEER_PS_STATE_DISABLED;
 		INIT_WORK(&arsta->update_wk, ath11k_sta_rc_update_wk);
-- 
2.53.0


