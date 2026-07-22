package com.shashi.utility;

import jakarta.mail.MessagingException;

public class MailMessage {
	public static void registrationSuccess(String emailId, String name) {

	}

	public static void transactionSuccess(String recipientEmail, String name, String transId, double transAmount) {

	}

	public static void orderShipped(String recipientEmail, String name, String transId, double transAmount) {
		
	}

	public static void productAvailableNow(String recipientEmail, String name, String prodName, String prodId) {
		
	}

	public static String sendMessage(String toEmailId, String subject, String htmlTextMessage) {
    return "SUCCESS";
	}
}
