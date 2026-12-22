Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE12606A333
	for <ath11k@archiver.kernel.org>; Tue, 22 Dec 2026 19:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T9e+Ovux;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yCutiq0v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=iMmmdYAytfosO4kFE8lXQCw7/P8Lr6X7DohRSI4Ni3g=; b=T9e+OvuxsSC6X8Xv1PJcYzY+nL
	GAaA+2TEakxtuwF5cPe6Wnum4T9a6j/TSbIA0CLPXoamFKELL2zc2GTYTZ1j2Ts9mJMfuXPsMusvC
	Tfdw5xjVjawPPVXMZUr/GMd9rGu48xm3BGPyZVT9IBIn2bPF1Xo2+pJz4E7gbOWCCAA1n/U7Q4QC0
	j+GdOKajVRd/v7CqGXT4Vd4RAcpWM5bT4Z/d9lPR5FVPpaGgbwYSZ8p1a86DIEd/r0v0xUjGIO9Ua
	vRaXOY3YcL88LzkNFhV0cRosxyIlso4HX6z/5h7Cg+rWsnIqHaBL8paja6rHewoUCJbNK4y5HP0i2
	eyeT1lfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5Rk-0000000BM7y-2NFB;
	Tue, 22 Dec 2026 19:22:52 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5Ri-0000000BM53-2OBu
	for ath11k@lists.infradead.org;
	Tue, 22 Dec 2026 19:22:51 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c56c646b924so183749966b.3
        for <ath11k@lists.infradead.org>; Tue, 22 Dec 2026 11:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797967369; x=1798572169; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iMmmdYAytfosO4kFE8lXQCw7/P8Lr6X7DohRSI4Ni3g=;
        b=yCutiq0v/2uLQ72MP05IdSgcsyvlIxildfmH8vvc2ZEhcOyeL1MRZg22ZjkOmQF1eP
         qgafOh1KLprx62o1c7T68Sjk9CgfZqRfn/9LmO5AOCOl1PEMCe6YWmhTAd6+buf3S99f
         jQpGtviNFebMpAEM3M4HRSMNXZhL/vHy4rzSxK089ajzmY6K8nzcgVcKp+2bjAexS9aN
         KLzChiHAacuY9uaDZJekzTGHRQwxYiCplF7N/U7DCJqTQYMQ1BABSiILg/hfZSn+0Nsz
         w+PSYE6xOkDHzY5l2TsAZQZVmsdIuxCYsOgSZ95RWSpPgzpGQcD8E/u88xekAhCCSzf/
         mQRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967369; x=1798572169;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iMmmdYAytfosO4kFE8lXQCw7/P8Lr6X7DohRSI4Ni3g=;
        b=RQ4dBk1DNb/nJ5bkJZ/zvCQDRfDLerVRoOQbZPCC5fWxDyuh87b9jKK/0PhyIHeYrE
         FFrbjkoD38CIvH0l/lQDTAVjxCT2uopK07oja8PquDg7gLulLd3dTllAZXYOHvXcyhVk
         qAdPpL2cCwOGkC+3S0lWcVLyIfEkEe8amFR0rQMESbS6iIQrBelsuI2a8vNpmjgr+ph6
         OHZZORZVNq9uXsBd7sar7i/g15DIJ0180rPVDG+0KSUzjTDptmWInbSB4mYoyOT15Exf
         GQQGa43k8ZmSclAkwsXP9N89oXSAa1jbg1C8aks+vkH0m64IJDqW/CuJoJ7UeCbbR1oL
         NEYQ==
X-Forwarded-Encrypted: i=1; AL+hErEOMn64qOFN7j5fdSi36GP2qHZcXMKizH95D3BAjTyHrS/2u0JNFS1KMSreN6IJMcWl6rTuj7E=@lists.infradead.org
X-Gm-Message-State: AB4q+uEY6ADCpuGLTlds6OYwbFlnkkfKVSUIT3VaCdR3VCzdUuS2ewx7
	BqiaySDxMwax+O5PFRAmIq+NJ0uBSEAZNdrLDAJJu3edthZkuj5o4Kz3WQ0do3qqAw==
X-Gm-Gg: AZFdTZdjXmAyy+Crv/tlqPW30gENNlHEo+5H6mdFI/oD3MHqlm3o6BcSfPE7rqkD9LK
	ILcYBoffr3LJ1TLztQXCUv+S49wFkBLPOFRXkkijpiVNS8G/rrNOHZJbTmjrdjtoAOB8TdiNQYD
	BPy0Q5Xs+15JgiNdeEs7JSzDmvTC5hL86qIaB0C/NXP9I7c3/V3iFN9rA6lO9dPnL57BHByiuMq
	PSY6RUx5o1KvoP58ZV8zboG03sXI3/XlEQKM2s8FllCr85dIkFRce9bkLVhNnVXEp3WMKwh0kLT
	32+E7FYQEI3CmhOFMV4XJuH/ovH+LKJdPHfwO7S4s9xi01tpHNC1ZM3Z/laH1b4dCFiox2uS+UB
	mCJqPBIZLPF7E+1FRzPJHBPFj3BiviPGBmfJbz+TUuv8gO8ZwGJCPMCiqbKN2vR6ww+jdA25MTY
	S08m01Wzrc6fPU0qfJ9zUub19iu9bFKdKNami76LvxFAy0hYHZXsRe9etX8KScsPhxl8t2pdg3B
	HTsLdHH04jozWnZn4BI/VPgrYXejn6J6uNjLkPkL4J2MISvaX8srJ/+aFDfC+F4oQOOXqxB6YYo
	36pHdhNUd0nlurCxf+SoTKAu1nCJ+DZRfzL7xsx8E6IfpA/wGQuoaU8rFP2QjvgbW6aVv0q/bFM
	uuQBDnrAb9u0rSf3YLoQXzcrP34s5zPGm6//cOM/TeTTmZo7EfQKybTfTObfhZgdZ+mkEBwU7Ze
	PEh85JU4Me36LcuXYUjw6ZwcYE7v1HUz/eC9y+X7u8uQLnF3NNsjjFrbjqxihgETAYhdtVaOaLQ
	ytp528xvJ/iyZs+i53HDecPEhW6kXPBk9Zl27bxX55V15uVseqps3x4F+uhC23yyP7jzz5t1bwY
	NZMFi2LRxOajVoSXIR1EfxCpZDz49es=
X-Received: by 2002:a17:907:1c8d:b0:c56:cc8e:ea4d with SMTP id a640c23a62f3a-c59ea82a1b9mr248986166b.36.1797967368475;
        Tue, 22 Dec 2026 11:22:48 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6326besm272828966b.50.2026.12.22.11.22.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:22:47 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Felix Fietkau <nbd@nbd.name>
Subject: [PATCH wireless-next v3 0/3] wifi: mac80211: accept merged TCP segments from drivers
Date: Tue, 22 Dec 2026 20:22:42 +0100
Message-ID: <20261222192245.297995-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_112250_622941_A334703D 
X-CRM114-Status: UNSURE (   7.27  )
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


