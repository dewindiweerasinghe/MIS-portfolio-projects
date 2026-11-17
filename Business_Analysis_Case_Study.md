# Business Analysis Case Study – Retail Order Process

## Problem
A small retailer records orders manually. Errors in quantities and delays in preparing sales reports occur.

## Objective
Document the current process and propose a more controlled order process.

## Stakeholders
Customer, Sales Assistant, Store Manager, Finance Assistant.

## Functional Requirements
| ID | Requirement |
|---|---|
| FR-01 | Staff can create a customer order. |
| FR-02 | System validates quantity is greater than zero. |
| FR-03 | System calculates order totals automatically. |
| FR-04 | System saves each order with a unique ID. |
| FR-05 | Authorized staff can search orders. |
| FR-06 | Manager can view a daily sales summary. |

## Non-functional Requirements
| ID | Requirement |
|---|---|
| NFR-01 | Only authorized staff can access order records. |
| NFR-02 | Common order searches should respond within 3 seconds under normal load. |
| NFR-03 | The process should be easy for new staff to learn. |

## Proposed TO-BE Process
1. Staff opens order entry.
2. Staff selects or registers a customer.
3. Staff adds products and quantities.
4. System validates entries and calculates totals.
5. Staff confirms the order.
6. System saves the order and creates a receipt.
7. Manager reviews the sales dashboard.

## Acceptance Criteria
Given a valid product is selected, when staff enters quantity 2 and confirms, then the system calculates the correct line total and saves the order with a unique ID.

## Portfolio extension
Create AS-IS and TO-BE BPMN diagrams and a Use Case Diagram using diagrams.net. Add the diagrams to this folder.
