Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA34606A31A
	for <ath11k@archiver.kernel.org>; Wed, 23 Dec 2026 06:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GGIWeb3U;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ne768zSb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jgqYPGGt2ceXyzF55nKpxbirrHcJA3SD4l7Xt2voUuU=; b=GGIWeb3UI/KShD
	zNY5V6eEtfFNALyr9peMEc2gxwMHB764M1kW9ODbkH5Q5+XilU/zsAGaX2DHnWkWdRvIEqOclv4iA
	U7DBOjKUm3qx2lG07qBjYOMuls39NVsfExJJJ1GD9zzld7vaZrFhOqd6BLkVZL8Wn5gz1WNpiKU+K
	RVBArIq8n+EPCh53iEBmL7by3h95l4THbu/pn0T+dTXdZgtYagdeNhY7NyIs5lyEajRKT9JCdfyCW
	KkWkQbGeFjAj7xza60oX4cvmRhH+U/RnFJ1r4sy2UIEWVHlDS5MwRfmDPeDiDN6aIWWLBusivHMl/
	w0yKjnoLJtF8hBd/pUTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG7J-0000000CdY2-33EC;
	Wed, 23 Dec 2026 06:46:29 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG73-0000000CdVu-0Kfy
	for ath11k@lists.infradead.org;
	Wed, 23 Dec 2026 06:46:27 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c56b64846dbso290863966b.1
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 22:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798008371; x=1798613171; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jgqYPGGt2ceXyzF55nKpxbirrHcJA3SD4l7Xt2voUuU=;
        b=ne768zSbImtqT76EeEK4fqMlgVbAtAaFJWHGxsBnzp5Dwquaq3yz/kWLgdJAEVcACq
         UJXjEQ/d0pM+NHD4TyVHgQvuiaAT09ehuSiyotEnLPsDQEWJUzU7U8Xe0oUFvoLdZOHA
         wQDGbvUUOsm3OzWsqm1SkNweOSkeuDFy8XZHXoP3gsPM5vEXF3OjVEgiO6kUDu7nTWl2
         8//wpRUTgtI9g2mkj1x8sXotHP6HiszBSYpWrsa7eABTMhQl+a8TWm94+h/LwrU7Fr3+
         lcgfx375WJBgJ0jZeb4WfyxxpLi6cV+wkCGiZp1LDUk9O6uFuV6Qz/z4P/LMNxjKru1M
         Nv3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798008371; x=1798613171;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jgqYPGGt2ceXyzF55nKpxbirrHcJA3SD4l7Xt2voUuU=;
        b=plY2b68ilQiX7AgnxtLnFx3K1rEVXDiRn8Om1kxL/3Hvn4vaEEJ0Oe6vuv1qTHpOzK
         cT4QBMzGKYb3Nzi5BZILr43mWNYBKr1Qi+4L6CfYVwmA59GLFh5ORsbW1Vic3TiUp7Rr
         WggQ8E158h+pdPirUu5oTE0jpQde26HTQ+WPvJa3DS21ix4q3NHqHN9kPHlH8eUHQMar
         dP8bw0CimFjS2baF2+NQh+/fqwwRgb5ShTTfyQ57gYRQwDIBNm5vOYln4C1QADTokq0/
         Bqtb8bZkiNPSlcke3RDXFGx7sRVFJqZwD63av/gx6U7wAFiO1QLHehUrvmE0+VuFEpAg
         kg9A==
X-Forwarded-Encrypted: i=1; AL+hErEVqFT9nVF55mclmzTjWA2BEieGWz9voAqIqYdTSsUGDyWtTKuCDQxYfxqOOxxbSrOxi1yqSPI=@lists.infradead.org
X-Gm-Message-State: AB4q+uEWSs3l5Q9FUCdqbJ5hZawCi4/mceiLlBzGjLlvv6A0rWd0LbKK
	fF2uYvuqEplb+/vnVoqFDkPu6fR6ZymJQbnPojvjgA6ZSyOgyOGKjHbPCnsOx3fl6A==
X-Gm-Gg: AZFdTZe9bjRHUJegI0LiKOPOubA9I4H+2UVdMAoHXtCj8xWLn7oQ/xp6SfAfFy8mjW2
	mubeRwRiJC98ApcuXB+pcp9FSd4XOJfKQRWam2X9I+lj19rSj5ZsNX7EkX47G+yUEZOrSMtKBZS
	qL3/uMT388qbWNQ8VruDU1OeHSFOmkyRVz1xkWqUUGWobJ/L9RRVab31P2e3zuOuQRshCYrRb9R
	w3HSt8c/Oj0DeQ5uRySDAIcR66wFEq28z58CljlF7uf+N/UD26QQyO/1bJ6OoEPh/RNXj0yoXEH
	EFMwH+Af9iscUWRKqhflHypqe9GWrWw6t1PJT2NxhQ9ybILmoCwvo5L9GUS2ef1365XH/Zc5pPM
	C19jv9COSvtAOaRjHKQohNI2Tmh4XeMf6GcPUrCtnvFT6JRBXELWgViBYwJv973zm9U7/5uZaAz
	4rKmM3mFLmn/0hgHTbBtmZfuoPt4ugzd+l28AG0FYF/RSk5lofYILB7lEIYS2/8CDQzKXeBSswT
	6dKE5N8iJ7wfAM5bdfIVej67EtCicYtPjXs3Mx/wRGsw/9of6k35lLjt2TSeTJV6bZ0DwxKgt9L
	Wu26WvZrnZQPjQX73ae0/DFQCUCRr9xX4qlNhIR7ALzoL7Ogd5aPwPDXcJYc8iQG2Pm9EBLNJ7n
	PZP+bvkdYrjQRk8wWw0OF964Nu//u8g6w/wRnZOWsFnVpfSnJzNG+zQfib7bUGOHWUqHwgJIV5j
	hufYNo0L83zIwmeggFmWIN9G4RJMCOXHBFH9/qpqgbcy214/croaJzpLz4JNHFs4dTY3whl21iM
	DZ9RVxFPErfGfSGl4bRB0RlNs/MrwrcG5PyCkbcJSuKYW2wBL+HDYd5kbbXkx6RiX9/4+SomVHP
	+XMm+kCfyvEcHvioGYqRJ6ExXAGDI/Mlpw==
X-Received: by 2002:a17:907:b41a:b0:c59:f610:994 with SMTP id a640c23a62f3a-c59f61010aamr181531466b.0.1798008371204;
        Tue, 22 Dec 2026 22:46:11 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a660d0asm303738766b.83.2026.12.22.22.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:46:10 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Alexander Wetzel <alexander@wetzel-home.de>
Subject: [PATCH wireless-next 2/4] wifi: mac80211: offer a group key to the driver after one used in software
Date: Wed, 23 Dec 2026 07:46:06 +0100
Message-ID: <54cc73243c4f66bc093e9bc0cdaa76135ff2dcba.1798007919.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798007919.git.julius@bairaktaris.de>
References: <cover.1798007919.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_224614_394137_20FC80DC 
X-CRM114-Status: GOOD (  11.85  )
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

The driver may leave a key to software, for example when it has no free
slot. From then on it gets no other key with the same key index either:
ieee80211_key_replace() offers the new key only if the old one was in
hardware. The group frames of the interface stay encrypted in software
until the key is removed, however often it is changed.

Before commit 62872a9b9a10 ("mac80211: Fix PTK rekey freezes and clear
text leak") every new key was offered. Do that again for group keys. A
pairwise key would need the aggregation sessions stopped for the change,
so leave these alone.

Fixes: 62872a9b9a10 ("mac80211: Fix PTK rekey freezes and clear text leak")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/mac80211/key.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/mac80211/key.c b/net/mac80211/key.c
index 0c94dbe298b78..56ebaa9d1b2e9 100644
--- a/net/mac80211/key.c
+++ b/net/mac80211/key.c
@@ -605,6 +605,9 @@ static int ieee80211_key_replace(struct ieee80211_sub_if_data *sdata,
 
 			if (new)
 				ret = ieee80211_key_enable_hw_accel(new);
+		} else if (new && !pairwise && !local->wowlan) {
+			/* the driver may take this one */
+			ret = ieee80211_key_enable_hw_accel(new);
 		}
 	} else {
 		if (!local->wowlan) {
-- 
2.53.0


