Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342578;
	b=A1OD4fmkgvTjYt+RetP4TfQChui2cfpX0Gm9y4h7HaauJOT26V+7P8+EeBKMOLVBMUjk
	 SKfrzm+A380Gi6Qn+X6u9Szai9DVmSOIJhn9sVDT4PIrFwYfFaMlsBzp1amE0r+fLHbgm
	 f/t7sjkj5SIi2oNY3PtqPYe+SZ9fzipomXpb8MC2l4vhzM+96p1ykuVBTR6A5V8DTtOFq
	 ZnCW7MfsWgYRBpQZXSqm7Xiu126fThT168X8roaXLTFauYGbRHwFZk3LcUn6IKpqZD/jP
	 vwRtdosi3rdZkHDYOEmu0adZ/kELvoHyW2tKtBPoz62VMeCQeeWTOoHeq4aeneNA8oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342578;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lexwGFY100x9sSOH+fngIoPjOJzKXk4I4eYMRycIua0=;
	b=4/Qxq9O+UMgGquI8YnlYGDsT261j+u68eRDKwB6mp53eanJSBD6kamInxX1eLSgsvLeF
	 giG1vMGLNnSOqXk+bArYREGuOZwzU57SLY7weUyiWckM0ijIeF5S6FUsDV7ktVOeMmERU
	 6+pfXexI6odTdvdoEIDDv/aR5K6cjcgNJc6YQqzX5ISditJkxJrDeCNnIb2bAulkU6dP/
	 RN5UTJ2IulRi6+UXBVoz3IyFBPRQ2mBq6DGNZPRXqNrUJgFYpVX+PxXuU6jQEefJF1noI
	 AU+BznG1VuwKuP/U0tQM3MODRStaPDft+uWc8d4KHuDEKiBrDzIpawoOMSaiedDG5dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nxuKYi5u;
	arc=none smtp.remote-ip=91.218.175.113
Received: from mta0.migadu.com (out-113.mta0.migadu.com [91.218.175.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A610606A31F
	for <kvmarm@lists.linux.dev>; Tue, 15 Dec 2026 13:49:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A610606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nxuKYi5u
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=9PI8Km1XSAcAeoW/+qp3/qT3yCA5QblyxofHWOOassA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797342574; v=1; x=1797947374;
 b=nxuKYi5uqt7uQWrsM0Spje7XJWUqkL7RYyWt7KjFm1r6BkvphWVtwVBo8Xy6yZrx0L8pI+Ht
 Cd/VLk0YiuDwa2l0xFHWofifbGzNig8AOiCtBVDxW/OHiTFg2Z40N+18cFPRbpM8BA4EXusKInL
 PjjjCzNz+UrNrepH3diBEyyo=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id ad0b44913483068b;
	Tue, 15 Dec 2026 13:49:32 +0000
X-Mizu-Trace-ID: ad0b44913483068b
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Quentin Perret <qperret@google.com>
Cc: sashiko-reviews@lists.linux.dev,
	kvmarm@lists.linux.dev,
	Oliver Upton <oupton@kernel.org>,
	Marc Zyngier <maz@kernel.org>,
	Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH v2] KVM: arm64: Retry a protected guest's fault when a pin returns -ENOMEM
Date: Tue, 15 Dec 2026 13:49:26 +0000
Message-ID: <20261215134926.3646380-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CAPwzONnJ6PiChq-mSSEhJaF6XuEovSsZbeTcXjgaSkSAQ8+nAw@mail.gmail.com>
References: <20261215091156.2373660-1-fuad.tabba@linux.dev> <sashiko-outbox-270294@kernel.org> <CA+EHjTxXu1ft5J-Nb8-LeTTk95aooJ6EadYqt=6HHkwVc=_U9A@mail.gmail.com> <CAPwzONnJ6PiChq-mSSEhJaF6XuEovSsZbeTcXjgaSkSAQ8+nAw@mail.gmail.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Quentin,

On Tue, 15 Dec 2026 12:28:43 +0000, Quentin Perret <qperret@google.com> wrote:
[...]
> The original discussion was about the VMM giving pinned memory to a
> pVM, but I think Sashiko's comment here is a bit different.
>
> Running out of memory budget under memcg, or running out of
> non-moveable pages in the system isn't something we can blame on the
> VMM. We really shouldn't livelock the vCPUs in this situation, IMO.
> So, unless there is a better way to differentiate the reasons why we
> got -ENOMEM back from pin_user_pages(), we can't just outright repaint
> it to 0...

Yup... I missed this.

We could make GUP return -EBUSY when a folio is left unmigrated, and
-ENOMEM only when an allocation fails. KVM would return to the guest
only on -EBUSY, wdyt:

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 82917dc9465ac..6b559886aae9e 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1875,9 +1875,9 @@ static int protected_pkvm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
 		kvm_send_hwpoison_signal(s2fd->hva, PAGE_SHIFT);
 		ret = 0;
 		goto dec_account;
-	} else if (ret == -ENOMEM) {
+	} else if (ret == -EBUSY) {
 		/*
-		 * GUP returns -ENOMEM when it can't migrate a folio for a
+		 * GUP returns -EBUSY when it can't migrate a folio for a
 		 * long-term pin, e.g. while another vCPU is pinning it.
 		 */
 		ret = 0;
diff --git a/mm/gup.c b/mm/gup.c
index 2b405cce2ca5c..1b9264ccfa27d 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -2377,10 +2377,13 @@ migrate_longterm_unpinnable_folios(struct list_head *movable_folio_list,
 			.reason = MR_LONGTERM_PIN,
 		};
 
-		if (migrate_pages(movable_folio_list, alloc_migration_target,
-				  NULL, (unsigned long)&mtc, MIGRATE_SYNC,
-				  MR_LONGTERM_PIN, NULL)) {
-			ret = -ENOMEM;
+		ret = migrate_pages(movable_folio_list, alloc_migration_target,
+				    NULL, (unsigned long)&mtc, MIGRATE_SYNC,
+				    MR_LONGTERM_PIN, NULL);
+		if (ret) {
+			/* A positive value is the number of folios left unmigrated. */
+			if (ret > 0)
+				ret = -EBUSY;
 			goto err;
 		}
 	}

I'll send this as v3, with the mm change as its own patch.

Cheers,
/fuad
