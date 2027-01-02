Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B0CF606A31F
	for <ath11k@archiver.kernel.org>; Sat,  2 Jan 2027 11:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AE4nCZ/U;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=domov.de header.i=@domov.de header.a=rsa-sha256 header.s=s697561 header.b=XjIUZsej
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:To:References:Message-Id:
	Content-Transfer-Encoding:Cc:Date:In-Reply-To:From:Subject:Mime-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aeIOnsdQ2ZgHMH5C6V5seZP2VO+RCtI8u4XmwOR/ehg=; b=AE4nCZ/Uh5kRoH
	zvdXcB+NANsy+lKndERlyQMhtocFzKGq430M3xBrCZKLttWumFMTk09JrthwYJzrMw32eINnl14Ze
	aa6dzQvPqbuQOyH1EaZQp3Jyp2AUih6ONVoxm2iJVOyZpAIeUAVS8G5Qb/bZ+lUVOAQiu6wminfwy
	Du0gJBxlnMEcSok5hXz39z3p3KMIPZc63YIX9gbSbUIj+eCRQwWVJxCI9cpP0IszpqhOpA3fidCWR
	1ZdIGoxdfDe083ed9Rfox4Q3X7mwKjYL09gndlIWAgRgFo662YbvaPiv47qykGSbj4bfoaoN4cftg
	iyrfysFDW444G/rDfGrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjxVY-00000002T7w-26KI;
	Sat, 02 Jan 2027 11:42:48 +0000
Received: from e3i680.smtp2go.com ([158.120.86.168])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjxVT-00000002T7V-3PC5
	for ath11k@lists.infradead.org;
	Sat, 02 Jan 2027 11:42:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=domov.de;
 i=@domov.de; q=dns/txt; s=s697561; t=1798890149; h=from : subject : to
 : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=aeIOnsdQ2ZgHMH5C6V5seZP2VO+RCtI8u4XmwOR/ehg=;
 b=XjIUZsejc9KpaC+1UGOzpij76mYmUHKMhEtRHTkon0rZQTEflDz8aT/6c7Cf8wYjubC2a
 A2hcauwSZXaYFkfB1DirQMMdxk3VyTGMKNVg0NkdRBiEHlgRJNXXXzEtV239OovQ1xpkIq/
 ewhpR4fBUqKTunoCLfSyHO5102UTr655nPHxD0tXBRaFmXs4ZeqRV5BBoPb8QheE5/hhFbk
 90vk4cBe0h34B0Qa8aNkx+Y+GXHf57Tzbutc3c0+y4xWi1T/SNZJaIytuhKfi5CbccMFVSE
 CiJeJjhI3VwOAOVSJCIfcxdjuRGnM+rMTEyuGw90rT+rdDIrXx44P7WpzDUA==
Received: from [10.240.241.197] (helo=mail.domov.de)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <ath11k@domov.de>)
	id 1xjxVD-AIkwcC8oxA1-XS7G;
	Sat, 02 Jan 2027 11:42:28 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 88F9343FD1;
	Sat, 02 Jan 2027 12:42:24 +0100 (CET)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.1\))
Subject: Re: ath11k: 802.11s peer stuck at 1 MPDU per PPDU until DELBA 
 (IPQ8074, WLAN.HK.2.9.0.1-02146)
From: Andreas Ufert <ath11k@domov.de>
In-Reply-To: <C98FFCD8-EEAE-4355-BF18-0FE86D3D623A@domov.de>
Date: Sat, 2 Jan 2027 12:42:10 +0100
Cc: linux-wireless@vger.kernel.org,
 fmaurer@disroot.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <1683C32B-8386-49BC-AAB5-05FD3FC643BD@domov.de>
References: <47133D6D-8DEF-42DB-A432-095B8DDF0974@domov.de>
 <C98FFCD8-EEAE-4355-BF18-0FE86D3D623A@domov.de>
To: ath11k@lists.infradead.org
X-Mailer: Apple Mail (2.3864.700.51.1.1)
X-Last-TLS-Session-Version: TLSv1.2
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 697561m:697561a_MogmP:697561sOu6w9NKWM
X-smtpcorp-track: DhEHOLDkA0Wr.7YKGD5veeddc.ysHEUQIM06j
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_034244_401990_E63CA487 
X-CRM114-Status: GOOD (  24.54  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-5.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

a follow-up to my mails of 11 and 13 November. I now know why the
link stays slow, and have a mac80211 change that repairs it. What
makes the sender lose its block ack session in the first place is
still open, and looks like a firmware question.

As before, I am not a wireless developer and relied heavily on an AI
assistant (Claude) for the analysis and this mail. Please correct
what does not make sense.

Setup as before: three Linksys MX4200 (IPQ8074, firmware
WLAN.HK.2.9.0.1-02146), OpenWrt 25.12.6, backports-6.18.55, 802.11s
with SAE, channel 100, HE80. R is the router, A and B are the APs.

Why it stays slow
-----------------
- The sender loses its TX BA session for one TID. The receiver still
  has the RX session.
- With the next traffic on that TID the sender's firmware sends a new
  ADDBA request. The dialog token is 1 in every RX session I recorded.
- mac80211 on the receiver takes the same token as an update of the
  running session. ath11k sets SUPPORTS_REORDERING_BUFFER, so there
  is no tid_rx to compare the timeout with, and the request is always
  declined.
- The TID stays at about one MPDU per PPDU until the receiver tears
  down its session. That is why the DELBA cured it.

Florian Maurer described the same receiver behaviour on 31 December,
there after a firmware restart of the sender [1]. I found no firmware
restart in my logs, and the peer links stayed up. So it also happens
in normal operation.

With a local patch the receiver stops the old session without a DELBA
and starts a new one when the token repeats. It does the same as [1],
but only for SUPPORTS_REORDERING_BUFFER. I have seen the objections
to [1] and do not propose mine for merging. iperf3 on the affected
TID, before any DELBA was sent:

              links   Mbit/s                  MPDU/PPDU
  unpatched      76   18-54 (median 29)       about 1-2
  patched        14   369-694                 15-27

I have not tested whether accepting the unchanged request without a
restart would be enough here.

How the session gets lost
-------------------------
47 events between 13 November and 2 January, on all three receivers
and on TIDs 0, 1, 3, 4, 6 and 7:

- In 43 of them both other nodes lost the session for the same TID
  towards the same receiver together. In the last three events I read
  tid_flags every 5 s, and both senders changed within about 5 s.
- Traffic on the TID is not needed. In several events the senders had
  sent nothing on it for hours.
- I found no link to load, time of day, uptime or client events.
- I could not find a DELBA. A fourth device (QCA9984, monitor mode)
  recorded channel 100 during the last four events. It picked up the
  DELBAs I triggered as a test, but none at the onset. In two events
  the sequence numbers of the management frames from the receiver to
  both senders continue without a gap across the onset. It cannot
  decode most HE data frames.

On the sender, tid_flags go from 0x101400c to 0x1014800, the same
value as after a DELBA from the receiver.

Questions, mainly for the firmware side
---------------------------------------
1. What can make the firmware drop a TX BA session on an idle TID, for
   two senders towards the same receiver at nearly the same time?
2. Could the firmware send a DELBA when it drops a session, or use a
   new dialog token for the next request? Either should let the
   receiver recover without a change in mac80211.
3. Can the firmware debug log (fw_dbglog_config) show the reason on
   IPQ8074, and how would I read it?

If you see the same symptom: on the receiver,

  echo "rx stop <tid>" > /sys/kernel/debug/ieee80211/phyX/\
netdev:<mesh-if>/stations/<sender>/agg_status

restores the speed at once, until the next event.

Correction to my first mail: the 11 Nov occurrence started between
13:17 and 14:17 CET, not between 12:17 and 13:17. The probe times
were in UTC. The flat 31-32 Mbit/s at 12:42 is an hourly transfer
that runs at that rate on a healthy link too.

The recordings, firmware counters and the patch are available on
request.

[1] =
https://lore.kernel.org/linux-wireless/20261231115241.1862098-1-fmaurer@di=
sroot.org/

Thanks,
Andreas Ufert=

