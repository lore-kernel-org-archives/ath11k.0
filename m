Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90680606A31A
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 06:45:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nkvPpga4;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=IQqSo1T9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=FjZk/NWAGovtX/tPPmeH2pixOydYEH8A9Jz4BTTgnBg=; b=nkvPpga4+ADaoI7LrhHQFc0IcW
	vK4FJNxfVdAyiZG/OrkiVaUcpFJ+8ZDQ0cHHpqHfh9sp7whQKB5xp1m6WYEPcwBKKo11YmFLWHyL2
	GMgYLKB9G+nnfw10QsKTyjlPgBNpAp6W64roW5gvd4BtpR36T95R721cVwki95mIowu4lXvIThyVg
	d5vlmBhPquJqZ3j2qR7Y8ncn9POmFL21Gma2oWS4a7+fpY73hgB/xLYxtKs6dmwsRI0uRsyn3jbl+
	fN04+np56HyTwMPzuN3Kc4MrO5v5bpkN0EmhHw1D0TBBGar9nzq5lzScqjS4wy3OZXHVz0t0oWyeQ
	qmtTxE5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG6H-0000000CdH7-18AL;
	Wed, 23 Dec 2026 06:45:28 +0000
Received: from mail-ed1-x532.google.com ([2a00:1450:4864:20::532])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG67-0000000CdDp-2eig
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 06:45:24 +0000
Received: by mail-ed1-x532.google.com with SMTP id 4fb4d7f45d1cf-6d3b66201ceso1043039a12.1
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 22:45:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798008314; x=1798613114; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FjZk/NWAGovtX/tPPmeH2pixOydYEH8A9Jz4BTTgnBg=;
        b=IQqSo1T94tRkYeldEOHRKHrQOMaK9AZ8jXd82wKqd8Y2yAPNKADzBjNzjxmyI04Ngp
         kf1ufAGwPFqNb4crirqQhnp0xnWZ1KqZ/FeWUwETI61cE9uYxM1+UyldX++fUsCz3vTZ
         M3polVXzuUc44bQJdcKSI+s6Ex5CLw/kQozNMA67B+DvvcGJ3ZmkyP4BPWDLK1/6A7w4
         C80xarRPkfe3tIZ6LPiCZvwmHy2OmNfKAclFlvGYDTGY53o4h3UV/2nuXH6tfDilSX6a
         RJbTGcQUlFOCKw+71Lr9CeaqW8rZswSqDYVEuJvULrsqY3vnzon811FHXU8M+3SHo1lG
         +Xjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798008314; x=1798613114;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FjZk/NWAGovtX/tPPmeH2pixOydYEH8A9Jz4BTTgnBg=;
        b=sSHvfgcEBtznedifJH48qr5QPMDcw+RAN1J+PmfMOttNto/1qfitMA+Q0CEmbzUJvR
         h4BlZTCJDmtQhvqzMzj/RFKyzdIUCL7lKWYtGC73SjH3aoPSJ8lRy3EojRjV1/dqr01v
         sH/efYMLNn07CZeDax+C8IXBPAuqG2m/DdhBKloOyLOufgLqfZYxegdPxNOA55mwGpGp
         2tpsEkFljefavSJU2ARJ1cvNPCTS/oKECZ9wehxsV5PaPzmzR+uSCgVePJvCHKrNykHg
         1KCA74SrwWYad4xH59sbQehgOlu3zxuvLETmA2ieLDvJG2Hbh/8gUcZsS0pP0vqPHMlm
         pbcA==
X-Gm-Message-State: AB4q+uGOl8JkJ47Ott3gz3MydYBg+w0O6AmRtmlCsj680cfKVPKITrso
	ONLSxXJjMRl7Il21DAAvDIk1ITK6QbA4VAX9ItB04WslRZs5Qk9OlBJBV8rhByI9qmAbvAB18dQ
	F2Vw/qm1a
X-Gm-Gg: AZFdTZeMj+7kB1Fd+SsUviYtfPvvLkC5FGwg0jROUv0i8lOR50crXh6GdfGGcXn6FX+
	6+00m2XDMPveS65sU4AncCbfYCLRvUkgzuno+nOZFzyTOoKBgIfgwlfkxBcDpc7lX5adbqVTl8E
	2kJaH26GkVZrL7Ja8WFbvLVKpkx7uHjDGFj6JGszUzYn9+5ebS49kxx6zVlc++oAN6+WSgAQ59X
	2dwe1AtPn8kVTk3T6cVFITMxi2JXQPXwPrcgJ/LL0V1Py1+RmZKf/n7xb4DD+h15PbRB8NVcMhb
	1OsrZeZ9grlw8D32W39AkdQbmv4wyCXOdas9wIF1UrZgc2U3LAt7uWiMh2RCu4x7OoRjkH6Nytq
	4ESVnMM5npw/xChrBO3TnJIpA3P+hCDgzm3m2Tk95L3xv4GqYmNqvRZ4lOG25in3JPMcKf4oDmj
	4Eprofv/k8Ac7nYetTYMX81K3G5rNYmAmSJPYtDEE9md0SjMw5Njg5EuhrNuPd/lEbsgE4pbsJT
	A0DSjYw9F3JH0CgZggiXNzOs8sHPoOM8TzdivrgQtxZwkEEHQGtLIxa+r35B0GNxO8lEk6SXzOy
	Vu3gpeyMxRc4+FveXDY5UxmyOmiNz4DvHjxBBbq3RwX9TNHJxWt9/R0yk/KANzKWF9ivdftx09D
	AENKludaEEFj3hJvV7cJ9zDmBXzsjOEYp+G5DeLASsaGsGg7kbej6ZYmKX8lTTJcIUJKhm20hmH
	fu2aovrND8gmjzAPzfgdA3nIDe5dMAR6iOR/YXoPNWIKNnKbf1DxSQbugSeZ4gp8oAnpvuK9IkQ
	oT1GYbafw7+/DRWvOdfVkSPzXn7eIkhZ+fsPuBmr4r7DjcYNDp2+LH/HlytNrcaKvOcvoPXIMJR
	UNpVXzQRsR0AvOrjUydEYTc5XkEGhHUuDw==
X-Received: by 2002:a05:6402:c51d:20b0:6d2:7730:4b94 with SMTP id 4fb4d7f45d1cf-6d2fef25e79mr1721395a12.12.1798007899501;
        Tue, 22 Dec 2026 22:38:19 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d51b307850sm53328a12.2.2026.12.22.22.38.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:38:18 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	John Crispin <john@phrozen.org>,
	Kalle Valo <kvalo@kernel.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 0/6] wifi: ath11k: support AP_VLAN, and encapsulation offload beyond it
Date: Wed, 23 Dec 2026 07:38:10 +0100
Message-ID: <cover.1797994692.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_224515_705936_6B4C6BEE 
X-CRM114-Status: UNSURE (   8.95  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With this series hostapd can put the stations of an ath11k access point
into VLANs (vlan_file, RADIUS, or a VLAN ID per passphrase). With
frame_mode=2 the hardware also builds the 802.11 header of 4-address and
multicast frames. That makes 4-address links work in this mode, and
multicast takes 7 % fewer CPU cycles per frame:

  2500 multicast frames/s of 1316 bytes   software   hardware
  cycles per frame                        110.5k     102.5k
  CPU busy, all cores                     3.6 %      3.4 %
  CPU busy, busiest core                  6.2 %      7.4 %

Patches 1 and 2 fix the 4-address mode of a station: a firmware recovery
lost it, and the first frames could go out without it. Patch 3 fixes the
frames that take the 802.11 path although the vdev is in Ethernet mode.
Patch 4 adds AP_VLAN, 5 and 6 the offloads.

Without patch 5 an ath10k station in 4-address mode got no ARP reply
through to the host behind it with frame_mode=2, and its firmware crashed
when it was sent 1400 byte frames. With it both are gone.

The numbers are from an IPQ8074 hw2.0 with WLAN.HK.2.12-01460, mean of
three runs of 10 s.

The group frames of the VLANs are encrypted in software here. A mac80211
series that lets a driver take their keys, with ath11k as its user,
follows on wireless-next.

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (6):
  wifi: ath11k: keep 4-address mode over a recovery
  wifi: ath11k: set the 4-address mode of a station at once
  wifi: ath11k: give an Ethernet mode vdev Ethernet frames
  wifi: ath11k: support AP_VLAN interfaces
  wifi: ath11k: offload the encapsulation of 4-address frames
  wifi: ath11k: offload the encapsulation of multicast frames

 drivers/net/wireless/ath/ath11k/core.c  |   4 +
 drivers/net/wireless/ath/ath11k/core.h  |   4 +-
 drivers/net/wireless/ath/ath11k/dp.h    |  14 +++
 drivers/net/wireless/ath/ath11k/dp_tx.c |  94 ++++++++++++--
 drivers/net/wireless/ath/ath11k/mac.c   | 161 ++++++++++++++++++------
 drivers/net/wireless/ath/ath11k/peer.c  |   3 +
 6 files changed, 231 insertions(+), 49 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0


