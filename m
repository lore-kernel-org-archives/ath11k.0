Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65A08606A338
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 19:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ANTmgXFT;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HgsiBBtA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=iMmmdYAytfosO4kFE8lXQCw7/P8Lr6X7DohRSI4Ni3g=; b=ANTmgXFTddK58lQ7Kdj5Bjs0MQ
	1mtgtBup+6iKYe1qwcu9MA4w52nPK/+yFGYNEk2Q3KJnx3OokT4R2g+0+QiZOWQezgMLzKdilpxiO
	g9DGsguVrIcyNmmGShR5UyPPa+fHcDwWyoJbHBYn9g/cCqFF8jUL7WW+z2d92Q2aCicLXiQ9bqpgO
	GwzS13lH5v+oXwUQfqG4FILbhaKCaFrWNy9H8lPVgdm8o4LKvjwL5rwiYNvYGOn8KLJWvu/2Mziy6
	1zceGVFF2NgLPxZhmdLVul4Il+5ANnUMy7TJn0pD1m1nGtPUxsej1TgO4mbKowroh3kIdf6pMQW3/
	rno2uYdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5Ra-0000000BLzd-14y0;
	Tue, 22 Dec 2026 19:22:42 +0000
Received: from mail-ed1-x52f.google.com ([2a00:1450:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5RX-0000000BLyh-2VWl
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 19:22:41 +0000
Received: by mail-ed1-x52f.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so1333512a12.2
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 11:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797967357; x=1798572157; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iMmmdYAytfosO4kFE8lXQCw7/P8Lr6X7DohRSI4Ni3g=;
        b=HgsiBBtAD064PMlNJZpjBBuU9zmHIZAswlpDhZht10SuDvaNsU98lljHethKhkeNlw
         y1Dru8T1F7iEex2VNhATudsqbdRR25FRB+pVdIczQB4F2VjXnueEPLjFdB8uXC9Ec5Rh
         VrMKi6mF24qxUcTXrWpqWA+Ps+tp5D34zAwfwH/0NfwXLoqn3HbklOnLMuJEjeKkBqAw
         nGRTSfvJTHLqtu7lduHuN6XlyP0GeRN317ridDNiv9y955vpspNPhS+p+O0LGUVed0PU
         EzX3nP5siFAXE7S9bcWtHK+DxwSznvl9jAIiFfz3SKdz3L+voqdGeOvKrnKQoMevFArm
         aePQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967357; x=1798572157;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iMmmdYAytfosO4kFE8lXQCw7/P8Lr6X7DohRSI4Ni3g=;
        b=iP3F3KIJxJHO9AyNpj/PDnsUUcB9H+xzXqPst9fjoldH/Y05KOSUpn2OS8Vo7jS3de
         LoCUdGQQW/nK9WpdI5Pk3VZrD7ra8f7D6R7vfV9t7N8fnXDcrfnsXrNp0n5ZeuZT1G1A
         gCgcGLiSMMf+TUy1nyW2Z+hx2S2OqX3WlPLabR6EYrsoWZD9gp67Jbc5+zHY6oKFddTr
         P/4cSnDUNcfLhv7RUQm0/GAFfpbiDrFwRxy3ej0z7X3VSw1mTERKWmPGKOAJin1cWs1A
         vAqKFyZj0SrjI8mBPcdt9xPpkA1JIAVh5x5WBodlDArIE51G1ceKuvsWsAiGkX9PeUsE
         5/kQ==
X-Forwarded-Encrypted: i=1; AL+hErH4vvUHoYTJ2UCJWxksaI94aWdmiTwNk4N8q7pslu1xFvrMI0vdTNB0sI48rgljVY06eBUluSI=@lists.infradead.org
X-Gm-Message-State: AB4q+uFgCxLMzzgWiiRgBEvBAjWpP/UBjJBhP5LgfSFAL8Uteo74nL/Y
	P8OHkfSJa1uVfceBpfoJAskB047wmUdgr42adqwgA8v9iO8fdsXNKBUPNlo8qoFNiw==
X-Gm-Gg: AZFdTZfhC3lohIGVDb2iXj4Xd+C3VEbZKrWFDH1H6gH3BCmue7VGo0+Uyf8z8Mm0Xt3
	nDH8z/CHC7vkpxT8uL1mcdd83NgT9Mc59zYsAnzHZNv2sS5FjQbtM619OmcMtM6+OOtasvsjdAE
	4efjf1FPXjJf0FXmGkhVTSzaV6+r3uvpMdcer76EbKOkWK1WnRfZ3Vlq5DAd0t3lv0uuORabiwA
	wQ+cWlIYkmg6nW6LkYJs7+mM6/TePkYAs4w6hMjRwGwKBTYDVwlu1PWWjszGxnSM6HzOLX3WLMU
	1nNhcH3IJjBeqVbLhVrYwtCsCmtC+0+MO3n6H6YwTfKkGSGGY7QjT1TTOEPWIE/ofyAEimZfHkC
	Dr7xMsqaUlA58X4+x889JpYTvEtyUsn2HfV+lS4++CDyKoHID88bcpbRg/OebbJEX1i1ewjjVUh
	4tVQrqQHiXTFQ3cyLuyIaYlr+NdERBGEkOdwXf4XhropnEUUEptglLUCWAm9t5UajmeeRbWWp+A
	DRdfQ47Z6GD5UWCaiYMg6XAMAxDuXSuWNM6kEBPzDcRvqfoRo2WubUqtifM7Dbv1UGQOx7334vE
	yz3grogptTr+d0CTWjIrIQB8rsT7yfT6lQG8c3dAZICRyk53a7i6KzT3zjsPQl3Zn6qkOa0iAZE
	Vnoa9gsWrivvZrgn3mBNEasfiRxEdvFaFMreYUoexl2aQga1aQcwskDNXDRwBZDmU+g5JuBBNCK
	RW6N79Jagjao7ZW6SZhIXlLywciA9OcwArGC2BpnB4tqmA9uqM5/CBjzXWhJgk48HFzU5a/XztG
	j875BCUuXXUQL3325Jz76kBw/PmjhVwn0cj0vYBmdGYws6bZzSJbNeeLuVYKGz9A89t4HJI6V7B
	b0td0A/SEwTcU3F6zXlTRUKjL9PtuzrU
X-Received: by 2002:a05:6402:2809:b0:6ce:eb7c:8bc with SMTP id 4fb4d7f45d1cf-6d2fef25f68mr1882027a12.13.1797967357175;
        Tue, 22 Dec 2026 11:22:37 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cecdb3195fsm2894341a12.2.2026.12.22.11.22.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:22:36 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Felix Fietkau <nbd@nbd.name>
Subject: [PATCH wireless-next v3 0/3] wifi: mac80211: accept merged TCP segments from drivers
Date: Tue, 22 Dec 2026 20:22:32 +0100
Message-ID: <20261222192235.294999-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_112239_655759_7B9927D0 
X-CRM114-Status: UNSURE (   7.08  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k can merge the TCP segments of a station while it empties the RX
ring. On an IPQ8074 access point this lowers the CPU load of a TCP upload
at 890 Mbit/s from 19-23 % to 14-16 %. These are the mac80211 changes it
needs. The ath11k patch [1] goes to ath-next once they are in.

Measured on OpenWrt's 7.3 kernel together with other datapath changes of
mine, one HE160 station, 4 TCP streams, means of 3 runs each, with the
merge off and on:

                        Mbit/s      % of four cores   busiest core %
                       off   on       off    on        off    on
  routed up, IPv4      891   888      19.0   13.7      51.0   31.4
  routed up, IPv6      891   891      21.9   14.8      29.4   21.3
  bridged up, IPv4     889   900      22.5   15.3      50.8   37.9
  bridged up, IPv6     883   881      23.1   16.3      36.7   24.2

Changes in v3:
- sent without the ath11k patch, based on wireless-next
- the change for frames between two stations is a patch of its own
- shorter messages and comments, no functional change

v2: https://lore.kernel.org/linux-wireless/20261207092404.3302929-1-julius@bairaktaris.de/

[1] https://lore.kernel.org/linux-wireless/20261207092404.3302929-4-julius@bairaktaris.de/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (3):
  wifi: mac80211: count the segments of a received GSO frame
  wifi: mac80211: keep the headers of a GSO frame between stations
  wifi: mac80211: let drivers look up the RX netdev of a station

 include/net/mac80211.h | 13 ++++++++++
 net/mac80211/rx.c      | 59 +++++++++++++++++++++++++++++++++++++-----
 2 files changed, 65 insertions(+), 7 deletions(-)


base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
-- 
2.53.0


